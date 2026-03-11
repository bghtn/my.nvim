return {
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      'williamboman/mason.nvim',
      'williamboman/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',
      'j-hui/fidget.nvim',
      { 'folke/lazydev.nvim', ft = 'lua', opts = {} },
    },
    config = function()
      require('fidget').setup()
      require('mason').setup()
      require('mason-tool-installer').setup {
        ensure_installed = {
          'ruff',
          'stylua',
        },
      }
      require('mason-lspconfig').setup {
        ensure_installed = {
          'lua_ls',
          'basedpyright',
          'gopls',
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

      vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition', silent = true })
      vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { desc = 'Go to declaration', silent = true })
      vim.keymap.set('n', 'gr', vim.lsp.buf.references, { desc = 'References', silent = true })
      vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'Hover docs' })
      vim.keymap.set('n', '<leader>lr', vim.lsp.buf.rename, { desc = 'Rename' })
      vim.keymap.set('n', '<leader>la', vim.lsp.buf.code_action, { desc = 'Code action' })
      vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format, { desc = 'Format' })
      vim.keymap.set('n', '<leader>lt', vim.lsp.buf.type_definition, { desc = 'Type definition' })
      vim.keymap.set('n', '<leader>ld', vim.diagnostic.open_float, { desc = 'Diagnostic float' })
      vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = 'Prev diagnostic' })
      vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = 'Next diagnostic' })
      vim.keymap.set('i', '<C-k>', vim.lsp.buf.signature_help, { desc = 'Signature help' })

      vim.diagnostic.config({ virtual_text = true, float = { border = 'rounded' } })

      -- Cycle basedpyright type checking mode: off -> basic -> standard -> strict -> all -> off
      -- Useful for temporarily tightening or loosening type checks without editing config
      local bp_modes = { 'off', 'basic', 'standard', 'strict', 'all' }
      vim.keymap.set('n', '<leader>lp', function()
        local client = vim.lsp.get_clients({ name = 'basedpyright' })[1]
        if not client then
          vim.notify('basedpyright not active', vim.log.levels.WARN)
          return
        end
        local current = client.config.settings.basedpyright.analysis.typeCheckingMode
        local next_mode = bp_modes[(vim.fn.index(bp_modes, current) + 2) % #bp_modes + 1]
        client.config.settings.basedpyright.analysis.typeCheckingMode = next_mode
        client.notify('workspace/didChangeConfiguration', { settings = client.config.settings })
        vim.notify('basedpyright: ' .. next_mode, vim.log.levels.INFO)
      end, { desc = 'Cycle type checking mode' })
    end,
  },
}
