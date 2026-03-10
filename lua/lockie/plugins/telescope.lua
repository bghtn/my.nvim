return {
    'nvim-telescope/telescope.nvim',
    dependencies = {
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    config = function()
        local telescope = require('telescope')
        telescope.setup {
            defaults = {
                sorting_strategy = 'ascending',
            },
            pickers = {
                find_files = { hidden = true },
            },
        }
        telescope.load_extension('fzf')
    end,
    keys = {
        { '<leader>ff', '<cmd>Telescope find_files<cr>', desc = 'Find files' },
        { '<leader>fg', '<cmd>Telescope live_grep<cr>',  desc = 'Live grep' },
        { '<leader>fb', '<cmd>Telescope buffers<cr>',    desc = 'Buffers' },
        { '<leader>fr', '<cmd>Telescope oldfiles<cr>',   desc = 'Recent files' },
        { '<leader>fh', '<cmd>Telescope help_tags<cr>',  desc = 'Help tags' },
        { '<leader>fp', '<cmd>Telescope git_files<cr>',    desc = 'Project files' },
        { '<leader>gb', '<cmd>Telescope git_branches<cr>', desc = 'Branches' },
        { '<leader>gc', '<cmd>Telescope git_commits<cr>',  desc = 'Commits' },
        { '<leader>gs', '<cmd>Telescope git_status<cr>',   desc = 'Status' },
    },
}
