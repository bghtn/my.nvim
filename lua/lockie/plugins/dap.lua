return {
  {
    'mfussenegger/nvim-dap',
    dependencies = {
      'mfussenegger/nvim-dap-python',
      'rcarriga/nvim-dap-ui',
      'nvim-neotest/nvim-nio',
    },
    config = function()
      local dap = require 'dap'
      local dapui = require 'dapui'
      local dap_python = require 'dap-python'

      -- debugpy installed via Mason
      local debugpy = vim.fn.stdpath('data') .. '/mason/packages/debugpy/venv/bin/python'
      dap_python.setup(debugpy)
      dap_python.test_runner = 'pytest'

      -- Override launch to use poetry venv
      dap.configurations.python = vim.tbl_map(function(c)
        c.pythonPath = function() return vim.fn.trim(vim.fn.system 'poetry run which python') end
        return c
      end, dap.configurations.python or {})

      dapui.setup()
      dap.listeners.after.event_initialized['dapui_config'] = dapui.open
      dap.listeners.before.event_terminated['dapui_config'] = dapui.close
      dap.listeners.before.event_exited['dapui_config'] = dapui.close

      vim.keymap.set('n', '<leader>db', dap.toggle_breakpoint, { desc = 'Toggle breakpoint' })
      vim.keymap.set('n', '<leader>dc', dap.continue, { desc = 'Continue' })
      vim.keymap.set('n', '<leader>di', dap.step_into, { desc = 'Step into' })
      vim.keymap.set('n', '<leader>do', dap.step_over, { desc = 'Step over' })
      vim.keymap.set('n', '<leader>dO', dap.step_out, { desc = 'Step out' })
      vim.keymap.set('n', '<leader>du', dapui.toggle, { desc = 'Toggle DAP UI' })
      vim.keymap.set('n', '<leader>dq', dap.terminate, { desc = 'Terminate' })
    end,
  },
}
