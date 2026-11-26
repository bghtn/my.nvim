-- Cursor settings
vim.o.guicursor = 'n-v-c:block,i-ci-ve:ver25,r-cr:hor20'

vim.o.number = true
vim.o.relativenumber = true

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

vim.o.smartindent = true

vim.o.wrap = false

vim.o.showmode = false

vim.o.updatetime = 250
vim.o.timeoutlen = 300

-- Needed so auto-session restores filetype/highlighting correctly
vim.o.sessionoptions = 'blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions'

vim.o.scrolloff = 10
vim.o.signcolumn = 'yes'

-- Off so colours come from the terminal's palette (Rex theme) rather than
-- hardcoded hex values.
vim.o.termguicolors = false
vim.o.cursorline = true
vim.o.mouse = 'a'

-- Auto set terminal title to "file - project - Neovim" (project only if in a git repo)
vim.o.title = true
vim.api.nvim_create_autocmd({ 'BufEnter', 'BufFilePost' }, {
  callback = function()
    local file = vim.fn.expand('%:t')
    if file == '' then file = '[No Name]' end
    local git_dir = vim.fn.finddir('.git', vim.fn.expand('%:p:h') .. ';')
    if git_dir ~= '' then
      local project = vim.fn.fnamemodify(git_dir .. '/..', ':p:h:t')
      vim.o.titlestring = file .. ' - ' .. project .. ' - Neovim'
    else
      vim.o.titlestring = file .. ' - Neovim'
    end
  end,
})
