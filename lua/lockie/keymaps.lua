-- Movement
vim.keymap.set('i', 'jj', '<Esc>', { noremap = false })

-- Clear highlights on search when pressing <Esc> in normal mode
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
