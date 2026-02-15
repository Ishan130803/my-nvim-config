-- Set leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.scriptencoding = 'utf-8'
vim.opt.encoding = 'utf-8'

local opts = { noremap = true, silent = true }

-- Indent current line in normal mode
vim.keymap.set('n', '>', '>>', opts)
vim.keymap.set('n', '<', '<<', opts)

-- vim.opt.fileencoding = 'utf-8'
