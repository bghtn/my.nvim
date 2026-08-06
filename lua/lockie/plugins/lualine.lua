return {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'echasnovski/mini.icons' },
    opts = {
         options = {
            theme = 'poimandres',
            -- theme = 'catppuccin-nvim', -- restore alongside the catppuccin spec in plugins/colorscheme.lua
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
            lualine_y = { 'location' },
            lualine_z = {
                function()
                    local git_dir = vim.fn.finddir('.git', vim.fn.expand('%:p:h') .. ';')
                    if git_dir == '' then return '' end
                    return vim.fn.fnamemodify(git_dir .. '/..', ':p:h:t')
                end,
            },
        },
    },
}
