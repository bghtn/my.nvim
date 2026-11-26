return {
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  keys = { { '<leader>lo', desc = 'Toggle format on save' } },
  config = function()
    vim.g.format_on_save_enabled = true
    require('conform').setup {
      format_on_save = function()
        if not vim.g.format_on_save_enabled then return nil end
        return { timeout_ms = 5000, lsp_format = 'fallback' }
      end,
      formatters_by_ft = {
        python = { 'black' },
        go = { 'gofmt' },
        lua = { 'stylua' },
        sql = { 'sqlfluff' },
        mysql = { 'sqlfluff' },
        javascript = { 'prettier' },
        javascriptreact = { 'prettier' },
        typescript = { 'prettier' },
        typescriptreact = { 'prettier' },
        json = { 'prettier' },
        jsonc = { 'prettier' },
      },
      formatters = {
        sqlfluff = {
          args = { 'format', '--dialect=ansi', '--disable-progress-bar', '-' },
        },
      },
    }

    vim.keymap.set('n', '<leader>lo', function()
      vim.g.format_on_save_enabled = not vim.g.format_on_save_enabled
      vim.notify('format on save: ' .. (vim.g.format_on_save_enabled and 'on' or 'off'), vim.log.levels.INFO)
    end, { desc = 'Toggle format on save' })
  end,
}
