-- Highlight text after highlighting
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})

-- Stop the default python ftplugin from auto-wrapping lines at textwidth
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'python',
  callback = function()
    vim.opt_local.textwidth = 0
    vim.opt_local.formatoptions:remove({ 't', 'c' })
  end,
})

-- Keep nvim's cwd in sync with oil so tools that shell out (e.g. lazygit) see
-- the directory/repo currently being browsed, not the one nvim started in.
vim.api.nvim_create_autocmd('User', {
  pattern = 'OilEnter',
  desc = "Change cwd to oil's current directory",
  callback = function(args)
    if args.data.buf ~= vim.api.nvim_get_current_buf() then return end
    local dir = require('oil').get_current_dir(args.data.buf)
    if dir and vim.fn.isdirectory(dir) == 1 then vim.fn.chdir(dir) end
  end,
})
