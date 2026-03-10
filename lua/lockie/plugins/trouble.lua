return {
  'folke/trouble.nvim',
  keys = {
    { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Diagnostics' },
    { '<leader>xb', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', desc = 'Buffer diagnostics' },
    { '<leader>xs', '<cmd>Trouble symbols toggle<cr>', desc = 'Symbols' },
    { '<leader>xq', '<cmd>Trouble qflist toggle<cr>', desc = 'Quickfix list' },
  },
  opts = {},
}
