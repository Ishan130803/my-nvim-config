return {
  {
    'vscode-neovim/vscode-multi-cursor.nvim',
    enabled = false,
    event = 'VeryLazy',
    cond = function()
      return vim.g.vscode -- load only inside VSCode
    end,
    opts = {
      -- Config is optional
      default_mappings = true,
      no_selection = false,
    },
  },
}
