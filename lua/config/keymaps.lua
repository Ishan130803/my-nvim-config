require 'config.common.keymaps'
if vim.g.vscode then
  require 'config.vsc.keymaps'
else
  require 'config.nvim.keymaps'
end

