return {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
         options = {
            theme = 'poimandres',
            globalstatus = true,
        },
        sections = {
            lualine_a = { 'mode' },
            lualine_b = { 'branch', 'diff', 'diagnostics' },
            lualine_c = { 'filename' },
            lualine_x = {
                {
                    function() return require('venv-selector').venv() end,
                    cond = function() return vim.bo.filetype == 'python' end,
                    icon = '',
                },
                'filetype',
            },
            lualine_y = { 'progress', 'location' },
            lualine_z = { function() return os.date '%H:%M' end },
        },
    },
}
