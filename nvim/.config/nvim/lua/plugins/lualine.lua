return {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
	options = {
	    theme  = "ayu_mirage",
	},
	sections = {
	    lualine_c = {{'filename', path = 1}}
	}
    }
}
