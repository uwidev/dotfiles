-- -- Faster experimental loader
vim.loader.enable()

-- Nerd
vim.g.have_nerd_font = true

-- Show line numbers and use relative
vim.opt.number = true
vim.opt.relativenumber = true

-- Prefer spaces
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

-- -- Prefer tabs
-- vim.opt.tabstop = 4
-- vim.opt.shiftwidth = 0 -- use tabstop value
-- vim.opt.softtabstop = -1 -- use shiftwidth value
-- vim.opt.expandtab = false

vim.opt.autoindent = true
vim.opt.smartindent = true

-- Try not to overflow
vim.opt.colorcolumn = '81' -- you should stop at 80

-- Do not use PEP8 for my own projects
vim.g.python_recommended_style = 0

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = 'a'

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Sync clipboard between OS and Neovim.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
-- vim.opt.clipboard = 'unnamedplus'

-- Word wrap adjustment
vim.opt.wrap = false -- wrap is on by default, uncomment to off
vim.opt.breakindent = true
-- vim.opt.showbreak = '󱞩 '
-- vim.opt.showbreak = '· '
vim.opt.breakindentopt = 'min:40,sbr'
vim.opt.linebreak = true -- soft wrap at word boundary

-- Better history management and concurrent editing
vim.opt.undofile = true -- Undotree all the way
vim.opt.swapfile = false
vim.opt.backup = false

-- See https://www.reddit.com/r/vim/comments/7uac23/comment/dtjdinh/?utm_source=share&utm_medium=web2x&context=3
vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter' }, {
	desc = 'Always update buffer to latest changes',
	pattern = '*',
	command = 'checktime',
})

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = 'yes'

-- Decrease update time, mainly useful for CursorHold events
vim.opt.updatetime = 50

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Preview substitutions live, as you type!
vim.opt.inccommand = 'split'

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 7

-- -- Enable folding
--
-- vim.opt.foldmethod = 'expr'
-- vim.opt.foldexpr = 'nvim_treesitter#foldexpr()'
--
-- vim.opt.foldtext = ''
-- vim.opt.foldlevel = 99
-- vim.opt.foldlevelstart = 99
-- vim.opt.foldnestmax = 4
--
-- -- -- Using UFO
-- -- vim.o.foldcolumn = '1' -- '0' is not bad
-- -- vim.o.foldlevel = 99 -- Using ufo provider need a large value, feel free to decrease the value
-- -- vim.o.foldlevelstart = 99
-- -- vim.o.foldenable = true

-- Conform (autoformat) setting
vim.g.disable_autoformat = true

-- Window title
vim.opt.title = true
vim.opt.titlelen = 0 -- do not shorten title
vim.opt.titlestring = 'nvim %{fnamemodify(expand("%:p"), ":~")}'

-- Diagnostics
vim.diagnostic.config {
	update_in_insert = false,
	severity_sort = true,
	float = { border = 'rounded', source = 'if_many' },
	underline = { severity = { min = vim.diagnostic.severity.WARN } },

	-- Can switch between these as you prefer
	virtual_text = true, -- Text shows up at the end of the line
	virtual_lines = false, -- Text shows up underneath the line, with virtual lines

	-- Auto open the float, so you can easily read the errors when jumping with `[d` and `]d`
	jump = {
		on_jump = function(_, bufnr)
			vim.diagnostic.open_float {
				bufnr = bufnr,
				scope = 'cursor',
				focus = false,
			}
		end,
	},
}

-- Plugins here name the colour groups lushwal publishes: Red, Green, Yellow,
-- Blue, Magenta, Cyan and the Back variants. A scheme that does not define them
-- (any machine without a wallust cache) leaves indent-blankline with a name it
-- cannot resolve, so those names are a contract: fill in an index-based
-- fallback wherever the active scheme left one undefined.
local palette_groups = {
	Red = 1,
	Green = 2,
	Yellow = 3,
	Blue = 4,
	Magenta = 5,
	Cyan = 6,
	RedBack = 1,
	GreenBack = 2,
	YellowBack = 3,
	BlueBack = 4,
	MagentaBack = 5,
	CyanBack = 6,
}

local function ensure_palette_groups()
	for name, index in pairs(palette_groups) do
		local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name })
		if not ok or next(hl) == nil then
			vim.api.nvim_set_hl(0, name, { ctermfg = index })
		end
	end
end

vim.api.nvim_create_autocmd('ColorScheme', { callback = ensure_palette_groups })
ensure_palette_groups()
