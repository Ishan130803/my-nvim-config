return {
    {
    "gbprod/yanky.nvim",
    event = "VeryLazy",
    dependencies = { "kkharji/sqlite.lua" }, -- optional for persistence
    config = function()
      require("yanky").setup({
        ring = { history_length = 100 },
        system_clipboard = { sync_with_ring = true },
        highlight = { on_put = true, on_yank = true },
      })

      -- Keymapjs
      vim.keymap.set("n", "p", "<Plug>(YankyPutAfter)")
      vim.keymap.set("n", "P", "<Plug>(YankyPutBefore)")
      vim.keymap.set("x", "p", "<Plug>(YankyPutAfter)")
      vim.keymap.set("x", "P", "<Plug>(YankyPutBefore)")

      -- Cycle through yank history
      vim.keymap.set("n", "<c-n>", "<Plug>(YankyCycleForward)")
      vim.keymap.set("n", "<c-p>", "<Plug>(YankyCycleBackward)")
    end,
  }
}