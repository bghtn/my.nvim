local ensure_installed = {
    'bash',
    'c',
    'lua',
    'luadoc',
    'markdown',
    'markdown_inline',
    'vim',
    'vimdoc',
    'diff',
    'html',
    'query',
    'python',
    'go',
    'gomod',
    'gosum',
    'gowork',
    'requirements',
    'toml',
    'json',
    'yaml',
    'dockerfile',
    'gitcommit',
    'gitignore',
    'regex',
    'comment',
}

return {
    {
        'nvim-treesitter/nvim-treesitter',
        branch = 'main',
        build = ':TSUpdate',
        lazy = false,
        config = function()
            require('nvim-treesitter').install(ensure_installed)

            vim.api.nvim_create_autocmd('FileType', {
                callback = function(args)
                    local bufnr = args.buf
                    local filetype = args.match
                    local lang = vim.treesitter.language.get_lang(filetype)
                    if not lang or not vim.treesitter.language.add(lang) then
                        return
                    end

                    local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(bufnr))
                    if ok and stats and stats.size > 100 * 1024 then
                        return
                    end

                    vim.treesitter.start(bufnr, lang)
                    vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

                    if filetype == 'markdown' then
                        vim.bo[bufnr].syntax = 'on'
                    end
                end,
            })
        end,
    },
    {
        'nvim-treesitter/nvim-treesitter-context',
        opts = { enable = false },
    },
}
