-- ┌─────────────────────────┐
-- │ Markdown tooling extras │
-- └─────────────────────────┘
--
-- Markdown helpers carried over from the previous config: preview through
-- 'md-render.nvim', inline images through 'image.nvim' (needs ImageMagick),
-- and table editing through 'vim-table-mode'.

-- Treat MDX as Markdown so markdown tooling (folds, conform, ...) applies.
vim.filetype.add({ extension = { mdx = 'markdown' } })

vim.pack.add({
  'https://github.com/delphinus/md-render.nvim',
  'https://github.com/3rd/image.nvim',
  'https://github.com/dhruvasagar/vim-table-mode',
})

-- Render Markdown previews in a split/tab. Note: '<Leader>m' is the MINI 'Map'
-- group in MiniMax, so the tab-preview mapping uses <Leader>mP to avoid
-- clashing with <Leader>mt (map toggle).
vim.keymap.set('n', '<Leader>mp', '<Plug>(md-render-preview)', { desc = 'Markdown preview (toggle)' })
vim.keymap.set('n', '<Leader>mP', '<Plug>(md-render-preview-tab)', { desc = 'Markdown preview in tab (toggle)' })
vim.keymap.set('n', '<Leader>md', '<Plug>(md-render-demo)', { desc = 'Markdown render demo' })

-- Inline image rendering (sixel backend; requires ImageMagick's 'magick' CLI).
require('image').setup({
  backend = 'sixel',
  processor = 'magick_cli',
  integrations = {
    markdown = {
      enabled = true,
      clear_in_insert_mode = false,
      download_remote_images = true,
      only_render_image_at_cursor = false,
      only_render_image_at_cursor_mode = 'popup',
      floating_windows = false,
      filetypes = { 'markdown', 'vimwiki' },
    },
    asciidoc = {
      enabled = true,
      clear_in_insert_mode = false,
      download_remote_images = true,
      only_render_image_at_cursor = false,
      only_render_image_at_cursor_mode = 'popup',
      floating_windows = false,
      filetypes = { 'asciidoc', 'adoc' },
    },
    neorg = { enabled = true, filetypes = { 'norg' } },
    rst = { enabled = true },
    typst = { enabled = true, filetypes = { 'typst' } },
    html = { enabled = false },
    css = { enabled = false },
  },
  max_width = nil,
  max_height = nil,
  max_width_window_percentage = 100,
  max_height_window_percentage = 100,
  scale_factor = 1.0,
  kitty_direct_chunk_size = 4096,
  window_overlap_clear_enabled = false,
  window_overlap_clear_ft_ignore = { 'cmp_menu', 'cmp_docs', 'snacks_notif', 'scrollview', 'scrollview_sign' },
  editor_only_render_when_focused = false,
  tmux_show_only_in_active_window = false,
  hijack_file_patterns = { '*.png', '*.jpg', '*.jpeg', '*.gif', '*.webp', '*.avif' },
})

-- Table editing. '<Leader>tm' / '<Leader>tr' are free in MiniMax ('<Leader>t'
-- only defines terminal mappings).
vim.g.table_mode_corner = '|'
vim.g.table_mode_corner_corner = '+'
vim.g.table_mode_corner_corner_align = '+'
vim.g.table_mode_align_everything = 1
vim.g.table_mode_fill_columns = 1
vim.keymap.set('n', '<Leader>tm', '<Cmd>TableModeToggle<CR>', { desc = 'Toggle table mode' })
vim.keymap.set('n', '<Leader>tr', '<Cmd>TableModeRealign<CR>', { desc = 'Realign table' })
