return {
  { 'tpope/vim-sleuth' },
  {
    'echasnovski/mini.ai',
    version = '*',
    opts = {},
  },
  {
    'echasnovski/mini.surround',
    version = '*',
    opts = {},
  },
  {
    'echasnovski/mini.pairs',
    version = '*',
    opts = {},
  },
  {
    'echasnovski/mini.icons',
    opts = {},
    init = function()
      package.preload['nvim-web-devicons'] = function()
        require('mini.icons').mock_nvim_web_devicons()
        return package.loaded['nvim-web-devicons']
      end
    end,
  },
}
