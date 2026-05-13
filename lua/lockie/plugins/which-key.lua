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
      { 'g', group = '+goto/comment' },
      { '<leader>a', group = 'ai' },
      { '<leader>d', group = 'debug' },
      { '<leader>t', group = 'testing' },
      { '<leader>f', group = 'find' },
      { '<leader>g', group = 'git' },
      { '<leader>l', group = 'lsp' },
      { '<leader>b', group = 'buffer' },
      { '<leader>w', group = 'window' },
      { '<leader>x', group = 'diagnostics' },
      { '<leader>v', group = 'venv' },
      { '<leader>?', function() require('which-key').show({ global = false }) end, desc = 'Buffer keymaps' },
      { '<leader>lo', desc = function() return 'Format on save: ' .. (vim.g.format_on_save_enabled and 'on' or 'off') end },
      {
        '<leader>aa',
        desc = function()
          local ok, api = pcall(require, 'supermaven-nvim.api')
          local state = ok and api.is_running() and 'on' or 'off'
          return 'Toggle SuperMaven: ' .. state
        end,
      },
      {
        '<leader>lp',
        desc = function()
          local client = vim.lsp.get_clients({ name = 'basedpyright' })[1]
          local mode = client and client.config.settings.basedpyright.analysis.typeCheckingMode or 'off'
          return 'Type checking: ' .. mode
        end,
      },
    },
  },
}
