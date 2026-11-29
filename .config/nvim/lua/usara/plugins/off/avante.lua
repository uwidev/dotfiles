vim.api.nvim_create_autocmd('PackChanged', {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == 'avante.nvim' and (kind == 'install' or kind == 'update') then
			-- Use `make BUILD_FROM_SOURCE=true` to build from source
			vim.system({ 'make' }, { cwd = ev.data.path }):wait()
		end
	end,
})

vim.pack.add {
	{
		src = 'https://github.com/yetone/avante.nvim',
		version = 'main', -- default
	},

	-- Deps
	'https://github.com/nvim-lua/plenary.nvim',
	'https://github.com/MunifTanjim/nui.nvim',

	-- Optional deps
	'https://github.com/MeanderingProgrammer/render-markdown.nvim',
	'https://github.com/hrsh7th/nvim-cmp',
	'https://github.com/nvim-tree/nvim-web-devicons', -- or 'echasnovski/mini.icons'
	'https://github.com/HakonHarnes/img-clip.nvim',
	'https://github.com/zbirenbaum/copilot.lua',
	'https://github.com/folke/snacks.nvim', -- for modern input UI
}

-- Config customizations
require('avante').setup {
	provider = 'ollama',
	providers = {
		openrouter = {
			__inherited_from = 'openai', -- OpenRouter uses an OpenAI-compatible API
			endpoint = 'https://openrouter.ai/api/v1',
			api_key_name = 'OPENROUTER_API_KEY',
			-- The specific model you want to use
			model = 'deepseek/deepseek-v4-flash',
		},
		ollama = {
      __inherited_from = "openai",
      api_key_name = "",
      endpoint = "http://127.0.0.1:11434/v1",
			-- model = 'batiai/qwen3.6-35b:iq3',
			model = 'maternion/strand-rust-coder:14b',
			-- model = 'qwen2.5-coder:14b',
			-- model = 'deepseek-coder-v2:16b',
			extra_request_body = {
				-- num_ctx = 8192,
				-- num_ctx = 32768,
				-- temperature = 0.0,
				-- top_p = 0.9,
				-- repetition_penalty = 1.1,
			},
      -- disable_tools = true,
		},
	},
}
