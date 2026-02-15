return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    lazy = false,
    opts = {
      highlight = { enable = true },
      indent = { enable = true },
      ensure_installed = {
        'lua',
        'vim',
        'vimdoc',
        'bash',
        'python',
        'javascript',
        'html',
        'css',
        'json',
        'c',
        'cpp',
      },
    },
  },
}
