require('usara.plugins.lushwal')
vim.pack.add { gh 'lukas-reineke/indent-blankline.nvim' }

require('ibl').setup {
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
}
