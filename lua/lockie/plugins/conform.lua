return {
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  opts = {
    format_on_save = {
      timeout_ms = 5000,
      lsp_format = 'fallback',
    },
    formatters_by_ft = {
      python = { 'ruff_format' },
      go = { 'gofmt' },
      lua = { 'stylua' },
    },
  },
}
