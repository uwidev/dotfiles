-- HongDown-aware sticky headings for 'nvim-treesitter-context'.
--
-- The markdown grammar only builds `section` nodes around ATX headings. Setext
-- headings (HongDown H1/H2) stay as siblings inside one flat section, so the
-- plugin's `(section) @context` query pins only the first heading of that flat
-- section and misses ATX H3 sections built on top of it. Reconstruct the
-- heading hierarchy from heading nodes and merge it with the plugin contexts.
-- Pinned setext headings get an ATX-style virtual prefix (`#` / `##`) without
-- changing the Markdown buffer itself.

local M = {}

local api, fn = vim.api, vim.fn

local contexts
local config
local original_get
local original_render_open
local heading_query
local cache = {}
local ns = api.nvim_create_namespace('user-markdown-context')

local function get_heading_query()
  if heading_query == nil then
    local ok, query = pcall(
      vim.treesitter.query.parse,
      'markdown',
      '[(atx_heading) (setext_heading)] @heading'
    )
    heading_query = ok and query or false
  end
  return heading_query or nil
end

local function heading_level(node)
  local kind = node:type()
  if kind == 'atx_heading' then
    for child in node:iter_children() do
      local level = child:type():match '^atx_h(%d)_marker$'
      if level then return tonumber(level) end
    end
  elseif kind == 'setext_heading' then
    for child in node:iter_children() do
      local child_type = child:type()
      if child_type == 'setext_h1_underline' then return 1 end
      if child_type == 'setext_h2_underline' then return 2 end
    end
  end
end

-- Only document/section headings define the outline; headings inside quotes
-- and list items are not sticky context.
local function is_outline_heading(node)
  local parent = node:parent()
  local kind = parent and parent:type()
  return kind == 'document' or kind == 'section'
end

local function get_headings(bufnr)
  local tick = api.nvim_buf_get_changedtick(bufnr)
  local cached = cache[bufnr]
  if cached and cached.tick == tick then return cached.headings end

  local ok, parser = pcall(vim.treesitter.get_parser, bufnr, 'markdown')
  if not ok or not parser then return {} end
  local ok_parse, trees = pcall(function() return parser:parse() end)
  if not ok_parse or not trees or not trees[1] then return {} end
  local query = get_heading_query()
  if not query then return {} end

  local headings = {}
  local ok_iter = pcall(function()
    for _, node in query:iter_captures(trees[1]:root(), bufnr) do
      if is_outline_heading(node) then
        local level = heading_level(node)
        if level then
          local row = node:range()
          headings[#headings + 1] = {
            row = row,
            level = level,
            setext = node:type() == 'setext_heading',
          }
        end
      end
    end
  end)
  if not ok_iter then headings = {} end
  table.sort(headings, function(a, b) return a.row < b.row end)
  cache[bufnr] = { tick = tick, headings = headings }
  return headings
end

local function range_height(range)
  return range[3] - range[1] + (range[4] == 0 and 0 or 1)
end

local function entries_from(ranges, lines)
  local entries = {}
  local idx = 1
  for _, range in ipairs(ranges or {}) do
    local height = range_height(range)
    if height > 0 then
      local entry_lines = {}
      for i = 1, height do
        entry_lines[i] = (lines and lines[idx]) or ''
        idx = idx + 1
      end
      entries[#entries + 1] = { range = range, lines = entry_lines, height = height }
    end
  end
  return entries
end

local function trim_entries(entries, limit, trim_outer)
  local total = 0
  for _, entry in ipairs(entries) do total = total + entry.height end

  while total > limit and #entries > 0 do
    local idx = trim_outer and 1 or #entries
    local entry = entries[idx]
    local excess = total - limit
    if entry.height <= excess then
      table.remove(entries, idx)
      total = total - entry.height
    else
      local height = entry.height - excess
      for i = entry.height, height + 1, -1 do entry.lines[i] = nil end
      entry.height = height
      entry.range = { entry.range[1], 0, entry.range[1] + height, 0 }
      total = limit
    end
  end
end

local function max_lines(winid)
  local lines = config.max_lines
  if type(lines) == 'string' then
    local percent = lines:match '^(%d+)%%$'
    local n = percent and tonumber(percent) or 0
    lines = math.ceil((n / 100) * api.nvim_win_get_height(winid))
  end
  if lines <= 0 then return math.huge end
  return lines
end

local function add_headings(winid, entries)
  local bufnr = api.nvim_win_get_buf(winid)
  local headings = get_headings(bufnr)
  if #headings == 0 then return entries end

  local top_row = fn.line('w0', winid) - 1
  local reference_row = config.mode == 'topline' and top_row
    or api.nvim_win_get_cursor(winid)[1] - 1

  local stack = {}
  for _, heading in ipairs(headings) do
    if heading.row > reference_row then break end
    while #stack > 0 and stack[#stack].level >= heading.level do
      stack[#stack] = nil
    end
    stack[#stack + 1] = heading
  end

  local seen = {}
  for _, entry in ipairs(entries) do seen[entry.range[1]] = true end

  local lines = api.nvim_buf_get_lines(bufnr, 0, -1, false)
  for _, heading in ipairs(stack) do
    if heading.row < top_row and not seen[heading.row] then
      seen[heading.row] = true
      entries[#entries + 1] = {
        range = { heading.row, 0, heading.row + 1, 0 },
        lines = { lines[heading.row + 1] or '' },
        height = 1,
      }
    end
  end

  table.sort(entries, function(a, b) return a.range[1] < b.range[1] end)
  return entries
end

function M.get(winid)
  winid = winid or api.nvim_get_current_win()
  local bufnr = api.nvim_win_get_buf(winid)
  if vim.bo[bufnr].filetype ~= 'markdown' then return original_get(winid) end

  local ranges, lines = original_get(winid)
  local entries = entries_from(ranges, lines)
  entries = add_headings(winid, entries)

  local limit = max_lines(winid)
  local available = api.nvim_win_get_cursor(winid)[1] - fn.line('w0', winid)
  if config.separator and available > 0 then available = available - 1 end
  limit = math.min(limit, math.max(0, available))
  trim_entries(entries, limit, config.trim_scope == 'outer')

  local out_ranges, out_lines = {}, {}
  for _, entry in ipairs(entries) do
    out_ranges[#out_ranges + 1] = entry.range
    for _, line in ipairs(entry.lines) do out_lines[#out_lines + 1] = line end
  end
  return out_ranges, out_lines
end

local function find_context_window(winid)
  for _, w in ipairs(api.nvim_list_wins()) do
    if w ~= winid and vim.w[w].treesitter_context then
      local cfg = api.nvim_win_get_config(w)
      if cfg.relative == 'win' and cfg.win == winid then return w end
    end
  end
end

-- Add the marker as inline virtual text, leaving the real heading text in place
-- for the source highlight extmarks copied by the plugin.
local function decorate_context(winid, ctx_ranges)
  local context_win = find_context_window(winid)
  if not context_win then return end

  local context_buf = api.nvim_win_get_buf(context_win)
  api.nvim_buf_clear_namespace(context_buf, ns, 0, -1)

  local headings = get_headings(api.nvim_win_get_buf(winid))
  local setext_levels = {}
  for _, heading in ipairs(headings) do
    if heading.setext then setext_levels[heading.row] = heading.level end
  end

  local line_count = api.nvim_buf_line_count(context_buf)
  local line_idx = 0
  for _, range in ipairs(ctx_ranges or {}) do
    for offset = 0, range_height(range) - 1 do
      local level = setext_levels[range[1] + offset]
      if level and line_idx < line_count then
        api.nvim_buf_set_extmark(context_buf, ns, line_idx, 0, {
          virt_text = { { string.rep('#', level) .. ' ', '@markup.heading.' .. level } },
          virt_text_pos = 'inline',
        })
      end
      line_idx = line_idx + 1
    end
  end
end

function M.setup()
  if original_get then return end
  contexts = require('treesitter-context.context')
  config = require('treesitter-context.config')
  original_get = contexts.get
  contexts.get = M.get

  local render = require('treesitter-context.render')
  original_render_open = render.open
  render.open = function(winid, ctx_ranges, ctx_lines, force_hl_update)
    original_render_open(winid, ctx_ranges, ctx_lines, force_hl_update)
    decorate_context(winid, ctx_ranges)
  end
end

vim.api.nvim_create_autocmd('BufWipeout', {
  group = vim.api.nvim_create_augroup('user-markdown-context', { clear = true }),
  callback = function(args) cache[args.buf] = nil end,
})

return M
