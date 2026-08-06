return {
  'folke/noice.nvim',
  event = 'VeryLazy',
  dependencies = { 'MunifTanjim/nui.nvim' },
  opts = {
    lsp = {
      progress = { enabled = false },
    },
    views = {
      mini = {
        timeout = 10000,
      },
    },
    routes = {
      { filter = { event = 'lsp', find = 'basedpyright' }, opts = { skip = true } },
      { filter = { event = 'notify', find = 'basedpyright' }, opts = { skip = true } },
    },
  },
}
