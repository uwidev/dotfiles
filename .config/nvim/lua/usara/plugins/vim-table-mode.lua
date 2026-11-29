vim.pack.add{ gh "dhruvasagar/vim-table-mode" }

vim.g.table_mode_corner = "|"
vim.g.table_mode_corner_corner = "+"
vim.g.table_mode_corner_corner_align = "+"

-- Auto-align on every change
vim.g.table_mode_align_everything = 1

-- Fill empty cells with spaces
vim.g.table_mode_fill_columns = 1

-- Keymaps
vim.keymap.set("n", "<leader>tm", ":TableModeToggle<CR>", { desc = "Toggle table mode" })
vim.keymap.set("n", "<leader>tr", ":TableModeRealign<CR>", { desc = "Realign table" })

-- -- Optional: Auto-toggle for markdown files
-- vim.api.nvim_create_autocmd("FileType", {
--   pattern = "markdown",
--   callback = function()
--     vim.cmd("TableModeEnable")
--   end,
-- })
