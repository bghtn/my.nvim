return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  opts = {
    preset = 'helix',
    delay = 100,
    icons = {
      mappings = vim.g.have_nerd_font,
    },
    win = {
      border = 'rounded',
      padding = { 1, 2 },
    },
    spec = {
      { '<leader>d', group = 'debug' },
      { '<leader>t', group = 'testing' },
      { '<leader>f', group = 'find' },
      { '<leader>g', group = 'git' },
      { '<leader>l', group = 'lsp' },
      { '<leader>b', group = 'buffer' },
      { '<leader>w', group = 'window' },
      { '<leader>x', group = 'diagnostics' },
      { '<leader>v', group = 'venv' },
      { '<leader>lo', desc = function()
        return 'Format on save: ' .. (vim.g.format_on_save_enabled and 'on' or 'off')
      end },
      { '<leader>lp', desc = function()
        local client = vim.lsp.get_clients({ name = 'basedpyright' })[1]
        local mode = client and client.config.settings.basedpyright.analysis.typeCheckingMode or 'off'
        return 'Type checking: ' .. mode
      end },
    },
  },
}
