-- ┌─────────────────────────┐
-- │ Markdown filetype tweaks │
-- └─────────────────────────┘
--
-- Keeps MiniMax's Markdown niceties (spell/wrap, link surrounding in
-- 'mini.surround') and swaps the tree-sitter folds for the HongDown-aware
-- heading/block folds from 'lua/user/markdown_fold.lua'.

-- Enable spelling and no wrap for window
vim.cmd('setlocal spell nowrap')

-- HongDown-style folds: heading levels plus structural lists/quotes/fences.
-- 'foldlevel' is window-local here so headings and top list items start open.
vim.opt_local.foldmethod = 'expr'
vim.opt_local.foldexpr = 'v:lua.require("user.markdown_fold").foldexpr()'
vim.opt_local.foldlevel = 2

-- Disable built-in `gO` mapping in favor of 'mini.basics'
vim.keymap.del('n', 'gO', { buffer = 0 })

-- Set markdown-specific surrounding in 'mini.surround'
vim.b.minisurround_config = {
  custom_surroundings = {
    -- Markdown link. Common usage:
    -- `saiwL` + [type/paste link] + <CR> - add link
    -- `sdL` - delete link
    -- `srLL` + [type/paste link] + <CR> - replace link
    L = {
      input = { '%[().-()%]%(.-%)' },
      output = function()
        local link = require('mini.surround').user_input('Link: ')
        return { left = '[', right = '](' .. link .. ')' }
      end,
    },
  },
}
