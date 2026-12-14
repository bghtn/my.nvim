return {
  'linux-cultist/venv-selector.nvim',
  dependencies = { 'neovim/nvim-lspconfig', 'nvim-telescope/telescope.nvim' },
  ft = 'python',
  -- Defaults find uv's per-project .venv (cwd/workspace searches)
  opts = {},
  keys = {
    { '<leader>vs', '<cmd>VenvSelect<cr>', desc = 'Select venv' },
  },
}
