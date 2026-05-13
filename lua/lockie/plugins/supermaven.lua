return {
  'supermaven-inc/supermaven-nvim',
  event = 'InsertEnter',
  opts = {
    keymaps = {
      accept_selection = '<Tab>',
      clear_suggestion = '<S-Tab>',
      accept_word = '<C-j>',
    },
    ignore_filetypes = { 'oil', 'TelescopePrompt', 'gitcommit' },
    disable_inline_completion = false,
    disable_keymaps = false,
  },
  keys = {
    {
      '<leader>aa',
      function()
        local api = require('supermaven-nvim.api')
        api.toggle()
        vim.notify('SuperMaven: ' .. (api.is_running() and 'on' or 'off'), vim.log.levels.INFO)
      end,
      desc = 'Toggle SuperMaven',
    },
  },
}
