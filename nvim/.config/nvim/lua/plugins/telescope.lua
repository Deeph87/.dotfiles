return {
    'nvim-telescope/telescope.nvim', 
    version = '*',
    dependencies = { 
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        'nvim-telescope/telescope-file-browser.nvim',
    },
    config = function()
        local telescope = require('telescope')

        telescope.setup({
          defaults = {
            preview = {
              hide_on_startup = false,
              treesitter = true,
            },
            wrap_results = false,
            sorting_strategy = "ascending",
            layout_strategy = 'horizontal',
            layout_config = {
              width = 0.97,
              height = 0.97,
              preview_width = 0.55,
            },
            path_display = { "tail" },
            file_ignore_patterns = {
              ".git/"
            },
            mappings = {
              i = {
                ['<C-S-p>'] = require('telescope.actions.layout').toggle_preview,
              },
            },
          },
          extensions = {
            file_browser = {
              grouped = true,
              depth = 3,
              collapse_dirs = false,
              hidden = { file_browser = true, folder_browser = false },
              respect_gitignore = true,
              git_status = true,
              display_stat = false,
            },
          },
        })
        telescope.load_extension('fzf')
        telescope.load_extension('file_browser')
    end
}
