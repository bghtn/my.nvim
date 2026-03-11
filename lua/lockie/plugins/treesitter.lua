return {
    {
        'nvim-treesitter/nvim-treesitter',
        branch = 'master',
        build = ':TSUpdate',
        config = function()
            require('nvim-treesitter.configs').setup {
                ensure_installed = {
                    'bash',
                    'c',
                    'lua',
                    'markdown',
                    'markdown_inline',
                    'vim',
                    'vimdoc',
                    'diff',
                    'html',
                    'luadoc',
                    'query',
                },
                auto_install = true,
                highlight = {
                    enable = true,
                    disable = function(_, buf)
                        local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
                        if ok and stats and stats.size > 100 * 1024 then
                            return true
                        end
                    end,
                    additional_vim_regex_highlighting = { 'markdown' },
                },
                indent = { enable = true },
            }
        end,
    },
    {
        -- Pins the current function/class/block header at the top of the screen
        -- as you scroll down through it
        'nvim-treesitter/nvim-treesitter-context',
        opts = { enable = false },
    },
}
