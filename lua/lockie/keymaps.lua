-- Exit insert mode on <Esc> in normal mode
vim.keymap.set('i', 'jj', '<Esc>', { noremap = false })

-- Clear highlights on search when pressing <Esc> in normal mode
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Half-page jumps but locks the cursor in the middle
vim.keymap.set('n', '<C-d>', '<C-d>zz', { noremap = false })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { noremap = false })

-- Same idea for search results
vim.keymap.set('n', 'n', 'nzz', { noremap = false })
vim.keymap.set('n', 'N', 'Nzz', { noremap = false })

-- Disable the arrow keys
vim.keymap.set('n', '<Up>', '<Nop>')
vim.keymap.set('n', '<Down>', '<Nop>')
vim.keymap.set('n', '<Left>', '<Nop>')
vim.keymap.set('n', '<Right>', '<Nop>')

-- Disable the mouse
vim.keymap.set('n', '<LeftMouse>', '<Nop>')
vim.keymap.set('n', '<RightMouse>', '<Nop>')
vim.keymap.set('v', '<LeftMouse>', '<Nop>')
vim.keymap.set('v', '<RightMouse>', '<Nop>')

-- Disable the scroll wheel
vim.keymap.set('n', '<ScrollWheelUp>', '<Nop>')
vim.keymap.set('n', '<ScrollWheelDown>', '<Nop>')

-- H and L are easier than ^ and $
vim.keymap.set({ 'n', 'v' }, 'H', '^')
vim.keymap.set({ 'n', 'v' }, 'L', '$')
