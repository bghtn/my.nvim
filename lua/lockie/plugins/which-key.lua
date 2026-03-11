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
      { '<leader>f', group = 'find' },
      { '<leader>g', group = 'git' },
      { '<leader>l', group = 'lsp' },
      { '<leader>b', group = 'buffer' },
      { '<leader>w', group = 'window' },
      { '<leader>x', group = 'diagnostics' },
      { '<leader>v', group = 'venv' },
    },
  },
}
