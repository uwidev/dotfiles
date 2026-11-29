vim.pack.add { gh 'uwidev/caption-editor.nvim' }
require('caption-editor').setup {
	keymaps = {
		toggle = '<leader>ce',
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
}
