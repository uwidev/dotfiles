-- ┌──────────────────────────┐
-- │ Restored UI/UX plugins  │
-- └──────────────────────────┘
--
-- Plugins carried over from the pre-MiniMax config: cursor animation, rainbow
-- delimiters, indent guides, indent detection, log highlighting, and the undo
-- tree. The `<Leader>ou` mapping lives in 'plugin/20_keymaps.lua'.

vim.pack.add({
  'https://github.com/sphamba/smear-cursor.nvim',
  'https://github.com/HiPhish/rainbow-delimiters.nvim',
  'https://github.com/lukas-reineke/indent-blankline.nvim',
  'https://github.com/NMAC427/guess-indent.nvim',
  'https://github.com/fei6409/log-highlight.nvim',
  'https://github.com/mbbill/undotree',
})

-- Palette contract: 'lushwal' defines Red..Cyan (and their *Back variants) from
-- the wallust palette; other schemes like 'minischeme' do not. Fill in
-- index-based fallbacks so indent-blankline and rainbow-delimiters never
-- reference undefined highlight groups.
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
local ensure_palette_groups = function()
  for name, index in pairs(palette_groups) do
    local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name })
    if not ok or next(hl) == nil then
      vim.api.nvim_set_hl(0, name, { ctermfg = index })
    end
  end
end
vim.api.nvim_create_autocmd('ColorScheme', { callback = ensure_palette_groups })
ensure_palette_groups()

-- Detect indentation from the current file.
require('guess-indent').setup({})

-- Animated cursor movement (values from the previous config).
require('smear_cursor').setup({
  smear_between_buffers = true,
  smear_between_neighbor_lines = true,
  scroll_buffer_space = true,
  legacy_computing_symbols_support = false,
  smear_insert_mode = true,
  stiffness = 0.8,
  trailing_stiffness = 0.6,
  stiffness_insert_mode = 0.7,
  trailing_stiffness_insert_mode = 0.7,
  damping = 0.95,
  damping_insert_mode = 0.95,
  distance_stop_animating = 0.5,
})

-- Colored bracket pairs using the palette groups above.
require('rainbow-delimiters.setup').setup({
  strategy = {
    [''] = 'rainbow-delimiters.strategy.global',
    vim = 'rainbow-delimiters.strategy.local',
  },
  query = {
    [''] = 'rainbow-delimiters',
    lua = 'rainbow-blocks',
  },
  priority = {
    [''] = 110,
    lua = 210,
  },
  highlight = {
    'RedBack',
    'GreenBack',
    'YellowBack',
    'BlueBack',
    'MagentaBack',
    'CyanBack',
  },
})

-- Indent guides: colored per level, including a distinct tab character.
require('ibl').setup({
  indent = {
    tab_char = '├',
    char = '│',
    highlight = {
      'Red',
      'Green',
      'Yellow',
      'Blue',
      'Magenta',
      'Cyan',
    },
  },
})

-- Highlight log levels in log files.
require('log-highlight').setup({})
