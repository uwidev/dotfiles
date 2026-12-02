-- The desktop has a wallust cache, so lushwal can compile the wallpaper
-- palette. A machine without one has nothing to build, so it falls back to a
-- bundled scheme with cterm values and lets the terminal palette supply the RGB.
local cache = vim.env.XDG_CACHE_HOME or (vim.fn.expand '~' .. '/.cache')
local palette = cache .. '/wal/colors.json'
local lushwal = vim.fn.filereadable(palette) == 1 and pcall(vim.cmd.colorscheme, 'lushwal')

vim.o.termguicolors = lushwal and true or false
if not lushwal then
	vim.cmd.colorscheme 'habamax'
end
