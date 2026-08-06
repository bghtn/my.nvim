-- Simple filetype-aware test runner. Replaces neotest, whose test-tree UI
-- was more trouble to drive than it was worth. Just runs the file/package's
-- tests in a terminal; use `require('dap-python').test_method()` (bound in
-- dap.lua) when you need to step through a specific test instead.
return {
  'folke/snacks.nvim',
  keys = {
    {
      '<leader>tt',
      function()
        local ft = vim.bo.filetype
        local cmd
        if ft == 'python' then
          local python = require('venv-selector').python() or 'python3'
          cmd = python .. ' -m pytest ' .. vim.fn.expand '%'
        elseif ft == 'go' then
          cmd = 'go test ./...'
        else
          vim.notify('No test command for filetype: ' .. ft, vim.log.levels.WARN)
          return
        end
        Snacks.terminal.toggle(cmd, { win = { position = 'bottom', height = 0.3 } })
      end,
      desc = 'Run tests (file/package)',
    },
  },
}
