return {
  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    opts = {
      textobjects = {
        select = {
          enable = true,
          lookahead = true,
          keymaps = {
            ['aa'] = '@parameter.outer',
            ['ia'] = '@parameter.inner',
            ['af'] = '@function.outer',
            ['if'] = '@function.inner',
            ['ac'] = '@class.outer',
            ['ic'] = '@class.inner',
            ['ii'] = '@conditional.inner',
            ['ai'] = '@conditional.outer',
            ['io'] = '@loop.inner',
            ['ao'] = '@loop.outer',
            ['at'] = '@comment.outer',
          },
        },
        move = {
          enable = true,
          set_jumps = true,

          goto_next_start = {
            [']m'] = '@function.outer',
            [']]'] = { query = '@class.outer', desc = 'Next class start' },
            [']o'] = '@loop.*',
            [']s'] = { query = '@local.scope', query_group = 'locals', desc = 'Next scope' },
            [']z'] = { query = '@fold', query_group = 'folds', desc = 'Next fold' },
          },

          goto_next_end = {
            [']M'] = '@function.outer',
            [']['] = '@class.outer',
          },

          goto_previous_start = {
            ['[m'] = '@function.outer',
            ['[['] = '@class.outer',
          },

          goto_previous_end = {
            ['[M'] = '@function.outer',
            ['[]'] = '@class.outer',
          },

          goto_next = {
            [']d'] = '@conditional.outer',
          },

          goto_previous = {
            ['[d'] = '@conditional.outer',
          },
        },
        swap = {
          enable = true,
          swap_next = {
            ['<space>i'] = '@parameter.outer',
          },
          swap_previous = {
            ['<space>o'] = '@parameter.outer',
          },
        },
      },
    },
  },
}
