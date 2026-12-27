-- ┌─────────────────────┐
-- │ Wallust color scheme │
-- └─────────────────────┘
--
-- 'lushwal' generates a colorscheme from the wallust palette cached by the
-- desktop at '$XDG_CACHE_HOME/wal/colors.json'. It replaces the 'minischeme'
-- set up in 'plugin/30_mini.lua' when a palette is available; otherwise that
-- baseline color scheme stays in place.
vim.pack.add({
  'https://github.com/rktjmp/lush.nvim',
  'https://github.com/rktjmp/shipwright.nvim',
  'https://github.com/uwidev/lushwal.nvim',
})

-- Configure the add-ons (extra highlight groups) for the MINI modules in use.
vim.g.lushwal_configuration = {
  addons = {
    mini_nvim = true,
  },
}

local cache_dir = vim.env.XDG_CACHE_HOME or (vim.fn.expand('~') .. '/.cache')
local palette = vim.fs.joinpath(cache_dir, 'wal', 'colors.json')
local lushwal_ok = vim.fn.filereadable(palette) == 1 and pcall(vim.cmd.colorscheme, 'lushwal')

-- 'lushwal' colors need true colors; without the palette fall back to MINI's own.
vim.o.termguicolors = lushwal_ok and true or false
if not lushwal_ok then pcall(vim.cmd.colorscheme, 'minischeme') end
