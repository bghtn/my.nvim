return {
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      'williamboman/mason.nvim',
      'williamboman/mason-lspconfig.nvim',
      'j-hui/fidget.nvim',
      'folke/lazydev.nvim',
    },
    config = function()
      require('lazydev').setup()
      require('fidget').setup()
      require('mason').setup()
      require('mason-lspconfig').setup {
        ensure_installed = {
          'lua_ls',
          'pyright',
          'gopls',
          'ruff',
        },
        handlers = {
          function(server_name)
            require('lspconfig')[server_name].setup {}
          end,
          ['lua_ls'] = function()
            require('lspconfig').lua_ls.setup {
              settings = {
                Lua = {
                  diagnostics = { globals = { 'vim' } },
                  workspace = { checkThirdParty = false },
                },
              },
            }
          end,
        },
      }

      vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
      vim.keymap.set('n', 'gr', vim.lsp.buf.references, { desc = 'References' })
      vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'Hover docs' })
      vim.keymap.set('n', '<leader>lr', vim.lsp.buf.rename, { desc = 'Rename' })
      vim.keymap.set('n', '<leader>la', vim.lsp.buf.code_action, { desc = 'Code action' })
      vim.keymap.set('n', '<leader>ld', vim.diagnostic.open_float, { desc = 'Diagnostic float' })
      vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = 'Prev diagnostic' })
      vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = 'Next diagnostic' })
    end,
  },
}
