return {
  'linux-cultist/venv-selector.nvim',
  branch = 'regexp',
  dependencies = { 'neovim/nvim-lspconfig', 'nvim-telescope/telescope.nvim' },
  ft = 'python',
  opts = {
    settings = {
      search = {
        poetry = {
          command = 'fd --type f --type l "^python$" /Users/lockie/Library/Caches/pypoetry/virtualenvs',
        },
      },
    },
  },
  keys = {
    { '<leader>vs', '<cmd>VenvSelect<cr>', desc = 'Select venv' },
  },
}
