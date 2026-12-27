-- Folds for markdown, tuned to HongDown output.
--
-- The tree-sitter markdown fold query builds folds from `section` nodes, but
-- setext headings do not nest those sections by heading level. Notes that use
-- `Title\n=====` and `Section\n-----` then collapse into one top-level fold.
-- Read the heading levels straight from the parse tree instead, which also
-- keeps headings inside code fences and YAML frontmatter out of the folds.
--
-- Fenced code blocks, list items and block quotes are folded from the same
-- tree. HongDown's structural forms (` -  ` items, 4-space continuations,
-- `~~~~` fences, `>` continuation lines) all parse through tree-sitter's
-- markdown grammar; only structural blocks fold, never paragraphs that
-- HongDown merely wrapped across lines.

local M = {}

local caches = {}
local heading_query = nil
local block_query = nil

local BLOCK_TYPES = {
	list_item = true,
	block_quote = true,
	fenced_code_block = true,
	indented_code_block = true,
}

local function is_block_marker(kind)
	return kind == 'block_continuation'
		or kind == 'block_quote_marker'
		or kind:match '^list_marker_' ~= nil
		or kind:match '^task_list_marker_' ~= nil
end

-- HongDown wraps list text by hand, so a single paragraph spanning several
-- lines is not a reason to fold. Fold a list item only when it has a nested
-- list or more than one block (extra paragraphs, a code block, a table, ...).
local function list_item_folds(node)
	local blocks = 0
	for child in node:iter_children() do
		local kind = child:type()
		if child:named() and not is_block_marker(kind) then
			if kind == 'list' then return true end
			blocks = blocks + 1
		end
	end
	return blocks > 1
end

-- Same rule for block quotes: a single wrapped paragraph is not a fold, but
-- multiple blocks or an embedded list are.
local function block_quote_folds(node)
	local blocks = 0
	for child in node:iter_children() do
		local kind = child:type()
		if child:named() and not is_block_marker(kind) then
			if kind == 'list' then return true end
			blocks = blocks + 1
		end
	end
	return blocks > 1
end

local function block_folds(node)
	local kind = node:type()
	if kind == 'list_item' then return list_item_folds(node) end
	if kind == 'block_quote' then return block_quote_folds(node) end
	return kind == 'fenced_code_block' or kind == 'indented_code_block'
end

local function get_heading_query()
	if heading_query == nil then
		local ok, parsed = pcall(vim.treesitter.query.parse, 'markdown', '[(atx_heading) (setext_heading)] @heading')
		heading_query = ok and parsed or false
	end
	return heading_query or nil
end

local function get_block_query()
	if block_query == nil then
		local ok, parsed = pcall(
			vim.treesitter.query.parse,
			'markdown',
			'[(list_item) (block_quote) (fenced_code_block) (indented_code_block)] @block'
		)
		block_query = ok and parsed or false
	end
	return block_query or nil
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

local function block_depth(node)
	local depth = 0
	local parent = node:parent()
	while parent do
		local kind = parent:type()
		if BLOCK_TYPES[kind] and block_folds(parent) then depth = depth + 1 end
		parent = parent:parent()
	end
	return depth
end

local function build_levels(buf)
	local ok, parser = pcall(vim.treesitter.get_parser, buf, 'markdown')
	if not ok or not parser then return nil end

	local ok_parse, trees = pcall(function() return parser:parse() end)
	if not ok_parse or not trees or not trees[1] then return nil end

	local q = get_heading_query()
	if not q then return nil end

	local headings = {}
	for _, node in q:iter_captures(trees[1]:root(), buf) do
		local level = heading_level(node)
		if level then headings[#headings + 1] = { row = node:range() + 1, level = level } end
	end
	table.sort(headings, function(a, b) return a.row < b.row end)

	local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
	local count = #lines
	local base = {}
	local starts = {}
	local current = 0
	local next_heading = 1
	for line = 1, count do
		local heading = headings[next_heading]
		if heading and heading.row == line then
			current = heading.level
			base[line] = current
			starts[line] = true
			while headings[next_heading] and headings[next_heading].row == line do
				next_heading = next_heading + 1
			end
		else
			base[line] = current
		end
	end

	local levels = {}
	for line = 1, count do
		levels[line] = base[line]
	end

	local bq = get_block_query()
	if bq then
		for _, node in bq:iter_captures(trees[1]:root(), buf) do
			local kind = node:type()
			if BLOCK_TYPES[kind] and block_folds(node) then
				local sr, _, er, ec = node:range()
				local start_line = sr + 1
				local last_line = math.min(count, ec > 0 and er + 1 or er)
				-- List items include the indentation of the next sibling and blank
				-- lines after their content; trim trailing boundary whitespace.
				while last_line > start_line do
					local text = lines[last_line] or ''
					if ec > 0 and last_line == er + 1 then text = text:sub(1, ec) end
					if text:match '^%s*$' then
						last_line = last_line - 1
					else
						break
					end
				end
				if last_line > start_line then
					local level = (base[start_line] or 0) + 1 + block_depth(node)
					for line = start_line, last_line do
						if level > (levels[line] or 0) then levels[line] = level end
					end
					starts[start_line] = true
				end
			end
		end
	end

	local result = {}
	for line = 1, count do
		result[line] = (starts[line] and '>' or '') .. (levels[line] or 0)
	end
	return result
end

---@param buf integer?
---@return string[]?
function M.levels(buf)
	buf = buf or vim.api.nvim_get_current_buf()
	local tick = vim.api.nvim_buf_get_changedtick(buf)
	local cache = caches[buf]
	if cache and cache.tick == tick then return cache.levels end

	local levels = build_levels(buf)
	if not levels then return nil end
	caches[buf] = { tick = tick, levels = levels }
	return levels
end

---@param lnum integer?
---@return string
function M.foldexpr(lnum)
	local levels = M.levels()
	if not levels then return '0' end
	return levels[lnum or vim.v.lnum] or '0'
end

vim.api.nvim_create_autocmd('BufWipeout', {
	group = vim.api.nvim_create_augroup('usara-markdown-fold', { clear = true }),
	callback = function(args) caches[args.buf] = nil end,
})

return M
