vim.api.nvim_set_hl(0, 'VM_Cursor', { fg = '#000000', bg = '#ff5555' })
vim.api.nvim_set_hl(0, 'VM_Extend', { fg = '#000000', bg = '#bd93f9' })
vim.api.nvim_set_hl(0, 'VM_Insert', { fg = '#000000', bg = '#50fa7b' })


return {
  {
    'mg979/vim-visual-multi',
    enabled = true,
    branch = 'master',
    lazy = false,
    vscode = true,
    init = function()
      -- optional: customize key mappings here if you want
      vim.keymap.set('i', 'jk', '<Esc>', { silent = true })
      -- vim.g.VM_default_mappings = 1
      vim.g.VM_leader = '\\'
      vim.g.VM_messages = 0
      vim.g.VM_verbose_commands = 0
      vim.g.VM_show_warnings = 0
      vim.g.VM_silent_exit = 0
      vim.g.VM_mouse_mappings = 1
      vim.g.VM_single_mode_maps = 1
      vim.g.VM_user_operators = {
        { gsiw = 5 }, 
        { gd = 1 },
        { cs = 2 },
      }
      vim.g.VM_maps = {
        ['Find Under'] = '\\n',
        ['Find Subword Under'] = '\\n',
        ['Select All'] = '\\A',
        ['Find with Regex'] = '<space>R',
        ['Add Cursor Down'] = 'zj',
        ['Add Cursor Up'] = 'zk',
        ['Exit'] = '<space>\\',
      } 
    end,
    config = function() 
      local map = vim.keymap.set
 
      map({"n"}, "\\<space>", "<Plug>(VM-Toggle-Mappings)", { silent = true, desc = "Toggle Visual Multi" })
      -- map({"n"}, "<space>c", "<Plug>(VM-Add-Cursor-At-Pos)", { silent = true, desc = "Add Cursor At Position" })
      map({"n", "v"}, "<space>\\", "<Plug>(VM-Exit)", { silent = true, desc = "Exit Visual Multi" })
      
      map({"n"}, "<space>mn", "<Plug>(VM-Run-Normal)", { silent = true, desc = "Run Normal Command on Cursors" })
    end,
  },
}
