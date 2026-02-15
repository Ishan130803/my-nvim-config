-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

require 'config.common.options'

if vim.g.vscode then
  require 'config.vsc.options'
else
  require 'config.nvim.options'
end
