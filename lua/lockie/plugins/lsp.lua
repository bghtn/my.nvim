return {
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      'mason-org/mason.nvim',
      'mason-org/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',
      'j-hui/fidget.nvim',
      { 'folke/lazydev.nvim', ft = 'lua', opts = {} },
    },
    config = function()
      require('fidget').setup({
        progress = {
          ignore = { 'basedpyright' },
        },
      })
      require('mason').setup()
      require('mason-tool-installer').setup {
        ensure_installed = {
          'ruff',
          'stylua',
          'debugpy',
          'sqlfluff',
          'prettier',
        },
      }
      require('mason-lspconfig').setup {
        ensure_installed = {
          'lua_ls',
          'basedpyright',
          'gopls',
          'sqls',
          'vtsls',
          'eslint',
        },
      }

      vim.lsp.config('lua_ls', {
        settings = {
          Lua = {
            diagnostics = { globals = { 'vim' } },
            workspace = { checkThirdParty = false },
          },
        },
      })

      local bp_mode_file = vim.fn.stdpath 'data' .. '/basedpyright_mode'
      local bp_saved_mode = 'off'
      local mf = io.open(bp_mode_file, 'r')
      if mf then
        bp_saved_mode = mf:read '*l' or 'off'
        mf:close()
      end
      vim.lsp.config('basedpyright', {
        settings = {
          basedpyright = {
            analysis = { typeCheckingMode = bp_saved_mode },
          },
        },
      })

      vim.lsp.config('vtsls', {
        settings = {
          typescript = {
            inlayHints = {
              parameterNames = { enabled = 'literals' },
              variableTypes = { enabled = true },
            },
          },
        },
      })

      vim.lsp.enable { 'lua_ls', 'basedpyright', 'gopls', 'sqls', 'vtsls', 'eslint' }

      vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition', silent = true })
      vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { desc = 'Go to declaration', silent = true })
      vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'Hover docs' })
      vim.keymap.set('n', '<leader>lr', vim.lsp.buf.rename, { desc = 'Rename' })
      vim.keymap.set('n', '<leader>la', vim.lsp.buf.code_action, { desc = 'Code action' })
      vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format, { desc = 'Format' })
      vim.keymap.set('n', '<leader>lt', vim.lsp.buf.type_definition, { desc = 'Type definition' })
      vim.keymap.set('n', '<leader>ld', vim.diagnostic.open_float, { desc = 'Diagnostic float' })
      vim.keymap.set('n', '[d', function() vim.diagnostic.jump({ count = -1 }) end, { desc = 'Prev diagnostic' })
      vim.keymap.set('n', ']d', function() vim.diagnostic.jump({ count = 1 }) end, { desc = 'Next diagnostic' })
      vim.keymap.set('i', '<C-k>', vim.lsp.buf.signature_help, { desc = 'Signature help' })

      vim.diagnostic.config { virtual_text = true, float = { border = 'rounded' } }

      -- Cycle basedpyright type checking mode: off -> basic -> standard -> strict -> all -> off
      local bp_modes = { 'off', 'basic', 'standard', 'strict', 'all' }
      vim.keymap.set('n', '<leader>lp', function()
        local client = vim.lsp.get_clients({ name = 'basedpyright' })[1]
        if not client then
          vim.notify('basedpyright not active', vim.log.levels.WARN)
          return
        end
        local current = client.config.settings.basedpyright.analysis.typeCheckingMode
        local idx = vim.fn.index(bp_modes, current)
        if idx == -1 then idx = 0 end
        local next_mode = bp_modes[(idx + 1) % #bp_modes + 1]
        client.config.settings.basedpyright.analysis.typeCheckingMode = next_mode
        client.notify('workspace/didChangeConfiguration', { settings = client.config.settings })
        vim.notify('basedpyright: ' .. next_mode, vim.log.levels.INFO)
        local f = io.open(bp_mode_file, 'w')
        if f then
          f:write(next_mode)
          f:close()
        end
      end, { desc = 'Cycle type checking mode' })
    end,
  },
}
