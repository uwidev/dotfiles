-- ┌──────────────────┐
-- │ Caption tooling  │
-- └──────────────────┘
--
-- Restored from the pre-MiniMax config:
-- - 'caption-editor.nvim' splits a caption line into tags and text and
--   validates tags against the caption pipeline's tag files.
-- - 'caption-image-preview.nvim' shows matching images next to caption files.
--
-- Mappings live in the '<Leader>c' group (see 'plugin/20_keymaps.lua').

vim.pack.add({
  'https://github.com/uwidev/caption-editor.nvim',
  'https://github.com/uwidev/caption-image-preview.nvim',
})

require('caption-editor').setup({
  keymaps = {
    toggle = '<Leader>ce',
  },
  auto_split = true,
  auto_unsplit = true,
  delimiter = ',',
  space_after_delimiter = true,
  section_delimiter = '|||',
  section_types = {
    'tags',
    'tags',
    'nl',
  },
  tag_validation = {
    enabled = true,
    tag_files = {
      '/home/timmy/in/caption-pipeline/tags.txt',
      '/home/timmy/tags.txt',
    },
    auto_validate = true,
    show_suggestions = true,
    debounce_ms = 200,
    search_tool = 'rg',
    force_spellcheck = nil,
    rank_method = 'raw',
    max_candidates = 200,
    suggestion_cache_ttl = 300,
    suggestion_cache_limit = 100,
  },
})

require('caption-image-preview').setup({
  split_ratio = 0.4,
  extensions = { '.jpg', '.jpeg', '.png', '.webp', '.gif' },
  caption_patterns = { '*.txt' },
  auto_update = true,
  split_padding = 2,
  keymaps = {
    toggle = '<Leader>cp',
    refresh = '<Leader>cr',
    adjust = '<Leader>ca',
    reset = '<Leader>cv',
  },
  auto_adjust_split = true,
})
