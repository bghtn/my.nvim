return {
  {
    'mfussenegger/nvim-dap',
    dependencies = {
      'nvim-neotest/nvim-nio',
      'rcarriga/nvim-dap-ui',
      'mfussenegger/nvim-dap-python',
      'theHamsta/nvim-dap-virtual-text',
    },
    config = function()
      local dap = require 'dap'
      local dapui = require 'dapui'
      local dap_python = require 'dap-python'

      dapui.setup {
        layouts = {
          -- Layout 1: minimal — console + repl only
          {
            elements = {
              { id = 'console', size = 0.7 },
              { id = 'repl',    size = 0.3 },
            },
            size = 12,
            position = 'bottom',
          },
          -- Layout 2: full
          {
            elements = {
              { id = 'scopes',      size = 0.4 },
              { id = 'breakpoints', size = 0.2 },
              { id = 'stacks',      size = 0.2 },
              { id = 'watches',     size = 0.2 },
            },
            size = 40,
            position = 'left',
          },
        },
      }

      require('nvim-dap-virtual-text').setup {
        commented = true, -- Show virtual text alongside comment
      }

      dap_python.setup(vim.fn.stdpath 'data' .. '/mason/packages/debugpy/venv/bin/python')

      -- Use venv-selector's active python for running user code
      dap.configurations.python = {
        {
          type = 'python',
          request = 'launch',
          name = 'Launch file',
          program = '${file}',
          pythonPath = function()
            return require('venv-selector').python()
          end,
          cwd = '${workspaceFolder}',
        },
      }

      vim.fn.sign_define('DapBreakpoint', {
        text = '',
        texthl = 'DiagnosticSignError',
        linehl = '',
        numhl = '',
      })

      vim.fn.sign_define('DapBreakpointRejected', {
        text = '', -- or "❌"
        texthl = 'DiagnosticSignError',
        linehl = '',
        numhl = '',
      })

      vim.fn.sign_define('DapStopped', {
        text = '', -- or "→"
        texthl = 'DiagnosticSignWarn',
        linehl = 'Visual',
        numhl = 'DiagnosticSignWarn',
      })

      -- Automatically open DAP UI on session start
      dap.listeners.after.event_initialized['dapui_config'] = function() dapui.open { layout = 1 } end

      local opts = { noremap = true, silent = true }

      vim.keymap.set('n', '<leader>db', function() dap.toggle_breakpoint() end, { desc = 'Toggle breakpoint', unpack(opts) })
      vim.keymap.set('n', '<leader>dc', function() dap.continue() end, { desc = 'Continue / Start', unpack(opts) })
      vim.keymap.set('n', '<leader>do', function() dap.step_over() end, { desc = 'Step over', unpack(opts) })
      vim.keymap.set('n', '<leader>di', function() dap.step_into() end, { desc = 'Step into', unpack(opts) })
      vim.keymap.set('n', '<leader>dO', function() dap.step_out() end, { desc = 'Step out', unpack(opts) })
      vim.keymap.set('n', '<leader>dq', function() dap.terminate() end, { desc = 'Terminate session', unpack(opts) })
      vim.keymap.set('n', '<leader>du', function() dapui.toggle() end, { desc = 'Toggle UI', unpack(opts) })
      vim.keymap.set('n', '<leader>dl', function() dapui.toggle { layout = 2 } end, { desc = 'Toggle full layout', unpack(opts) })
      vim.keymap.set('n', '<leader>td', function() dap_python.test_method() end, { desc = 'Debug nearest test', unpack(opts) })
    end,
  },
}
