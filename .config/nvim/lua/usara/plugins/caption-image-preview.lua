vim.pack.add { gh 'uwidev/caption-image-preview.nvim' }

require('caption-image-preview').setup {
	split_ratio = 0.4,
	extensions = { ".jpg", ".jpeg", ".png", ".webp", ".gif" },
	caption_patterns = { "*.txt" },
	auto_update = true,
	split_padding = 2,
	keymaps = {
		toggle = "<leader>cip",
		refresh = "<leader>cir",
		adjust = "<leader>cia",
		reset = "<leader>civ"
	},
	auto_adjust_split = true,
}
