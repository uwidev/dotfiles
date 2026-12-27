-- ┌────────────────────────┐
-- │ Fold title padding     │
-- └────────────────────────┘
--
-- Show one cell of padding between a closed fold's title and its fill
-- character, in every filetype. Native fold rendering keeps the title's
-- syntax highlighting; persistent inline virtual spaces are kept at the end
-- of visible closed-fold header lines. State is tracked per window so split
-- views of the same buffer agree on which lines need padding.

local ns = vim.api.nvim_create_namespace('usara-fold-pad')
local win_rows = {} -- winid -> { buf = integer, rows = { [row] = end_col } }
local buf_marks = {} -- bufnr -> { [row] = { id = integer, col = integer } }

local has_mark = function(buf, id)
  local ok, pos = pcall(vim.api.nvim_buf_get_extmark_by_id, buf, ns, id, {})
  return ok and pos and #pos > 0
end

local update_marks = function(buf, desired)
  local existing = buf_marks[buf] or {}
  local next_marks = {}
  for row, col in pairs(desired) do
    local cur = existing[row]
    if cur and cur.col == col and has_mark(buf, cur.id) then
      next_marks[row] = cur
    else
      if cur then pcall(vim.api.nvim_buf_del_extmark, buf, ns, cur.id) end
      local id = vim.api.nvim_buf_set_extmark(buf, ns, row, col, {
        virt_text = { { ' ', 'Folded' } },
        virt_text_pos = 'inline',
      })
      next_marks[row] = { id = id, col = col }
    end
  end
  for row, cur in pairs(existing) do
    if not next_marks[row] then pcall(vim.api.nvim_buf_del_extmark, buf, ns, cur.id) end
  end
  buf_marks[buf] = next_marks
end

local refresh = function(buf)
  if not vim.api.nvim_buf_is_valid(buf) then
    buf_marks[buf] = nil
    return
  end
  local desired = {}
  for win, entry in pairs(win_rows) do
    if not vim.api.nvim_win_is_valid(win) then
      win_rows[win] = nil
    elseif entry.buf == buf then
      for row, col in pairs(entry.rows) do desired[row] = col end
    end
  end
  update_marks(buf, desired)
end

vim.api.nvim_set_decoration_provider(ns, {
  on_win = function(_, winid, bufnr, toprow, botrow)
    local rows = {}
    if vim.api.nvim_get_option_value('foldenable', { win = winid }) then
      vim.api.nvim_win_call(winid, function()
        local last = vim.api.nvim_buf_line_count(bufnr) - 1
        for row = math.max(toprow, 0), math.min(botrow, last) do
          local lnum = row + 1
          if vim.fn.foldclosed(lnum) == lnum then
            local line = vim.api.nvim_buf_get_lines(bufnr, row, row + 1, false)[1]
            if line and line ~= '' then rows[row] = #line end
          end
        end
      end)
    end
    local prev = win_rows[winid]
    win_rows[winid] = { buf = bufnr, rows = rows }
    if prev and prev.buf ~= bufnr then refresh(prev.buf) end
    refresh(bufnr)
    return false
  end,
})
