vim.pack.add { gh 'nvim-mini/mini.nvim' }

-- Better Around/Inside textobjects
--
-- Examples:
--  - va)  - [V]isually select [A]round [)]paren
--  - yiiq - [Y]ank [I]nside [I]+1 [Q]uote
--  - ci'  - [C]hange [I]nside [']quote
require('mini.ai').setup {
	-- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
	custom_textobjects = {
		N = require('mini.extra').gen_ai_spec.number(),
	},
	mappings = {
		around_next = 'aa',
		inside_next = 'ii',
	},
	n_lines = 500,
}

-- Add/delete/replace surroundings (brackets, quotes, etc.)
--
-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
-- - sd'   - [S]urround [D]elete [']quotes
-- - sr)'  - [S]urround [R]eplace [)] [']
require('mini.surround').setup()

-- Simple and easy statusline.
--  You could remove this setup call if you don't like it,
--  and try some other statusline plugin
local statusline = require 'mini.statusline'
-- Set `use_icons` to true if you have a Nerd Font
statusline.setup { use_icons = vim.g.have_nerd_font }

-- You can configure sections in the statusline by overriding their
-- default behavior. For example, here we set the section for
-- cursor location to LINE:COLUMN
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function()
	return '%2l:%-2v'
end

require('mini.comment').setup {
	options = {
		-- This function can return custom comment strings
		custom_commentstring = function()
			local ft = vim.bo.filetype
			-- fix for mpv.conf
			-- sometimes it uses ; instead of #
			if ft == 'confini' then
				return '# %s'
			end
			return nil -- Let it use the default logic
		end,
	},
}

require('mini.align').setup {}

require('mini.statuscolumn').setup {}

require('mini.move').setup {}

require('mini.align').setup {}
