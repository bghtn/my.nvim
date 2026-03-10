-- My init file (forked from kickstart)

-- Leader (must be set before loading lazy):
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

require("lockie")

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = false

-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)
