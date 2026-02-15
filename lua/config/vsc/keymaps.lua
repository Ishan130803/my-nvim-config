-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Keymaps are automatically loaded on the VeryLazy event
-- Add any additional keymaps here
local vscode = require 'vscode-neovim'
local opts = { noremap = true, silent = true }

vim.o.clipboard = ''
vim.api.nvim_set_hl(0, 'IncSearch', { bg = '#ffcc00', fg = '#000000' })

-- Disable the spacebar key's default behavior in Normal and Visual modes
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })
-- vim.keymap.set({ 'n', 'v' }, 'x', '_x', opts)

vim.keymap.set('n', '<leader>Y', ':%y+<CR>', opts)
-- Indent and keep selection in visual mode
vim.keymap.set('v', '>', '>gv', opts)
vim.keymap.set('v', '<', '<gv', opts)

-- vim.keymap.set({ "n", "v", "i" }, "<A-o>", function()
--   local count = vim.v.count1  -- if no count given, defaults to 1
--   for _ = 1, count do
--     vim.fn.VSCodeNotify('workbench.action.nextEditorInGroup')
--   end
-- end, { desc = "Next editor tab" })

-- vim.keymap.set({ "n", "v", "i" }, "<A-i>", function()
--   local count = vim.v.count1
--   for _ = 1, count do
--     vim.fn.VSCodeNotify('workbench.action.previousEditorInGroup')
--   end
-- end, { desc = "Previous editor tab" })
vim.keymap.set({ 'v', 'n' }, 'x', '"_x', { desc = 'Delete without overwriting register' })
vim.keymap.set({ 'v', 'n' }, 'X', '"_X', { desc = 'Delete before cursor without overwriting register' })

-- Rebind 'm' to set marks manually
for c = string.byte 'A', string.byte 'Z' do
  local mark = string.char(c)
  vim.keymap.set('n', 'm' .. mark, function()
    vim.cmd('mark ' .. mark)
  end, { desc = 'Set global mark ' .. mark })
end

for c = string.byte 'a', string.byte 'z' do
  local mark = string.char(c)
  vim.keymap.set('n', 'm' .. mark, function()
    vim.cmd('mark ' .. mark)
  end, { desc = 'Set global mark ' .. mark })
end

local function mapMove(key, direction)
  vim.keymap.set({ 'n' }, key, function()
    local count = vim.v.count
    local v = 1
    local style = 'wrappedLine'
    if count > 0 then
      v = count
      style = 'line'
    end
    vscode.action('cursorMove', {
      args = {
        to = direction,
        by = style,
        value = v,
      },
    })
  end, options)
end

mapMove('k', 'up')
mapMove('j', 'down')

vim.keymap.set({ 'n', 'v' }, 'U', ':redo<CR>', opts)
-- Insert a blank line *below* without moving the cursor

vim.keymap.set('n', 'K', "mzi<CR><Esc>'z", { silent = true, noremap = true, desc = 'Break line at cursor (keep cursor on new line)' })

-- local cursors = require 'vscode-multi-cursor'
-- vim.keymap.set({ 'n', 'x' }, '<leader>c', cursors.create_cursor, { expr = true, desc = 'Create cursor' })
-- vim.keymap.set({ 'n' }, '<leader>cc', cursors.cancel)
-- vim.keymap.set({ 'n', 'x' }, '<leader>i', cursors.start_left)
-- vim.keymap.set({ 'n', 'x' }, '<leader>I', cursors.start_left_edge)
-- vim.keymap.set({ 'n', 'x' }, '<leader>a', cursors.start_right)
-- vim.keymap.set({ 'n', 'x' }, '<leader>A', cursors.start_right)
-- vim.keymap.set({ 'n' }, '[<leader>c', cursors.prev_cursor)
-- vim.keymap.set({ 'n' }, ']<leader>c', cursors.next_cursor)
-- vim.keymap.set({ 'n' }, '<leader>cs', cursors.flash_char)
-- vim.keymap.set({ 'n' }, '<leader>cw', cursors.flash_word)
-- -- vim.keymap.set('n', '<leader>n', '<leader>ciw*', { remap = true })
-- vim.keymap.set('n', '<leader>n', function()
--   local count = vim.v.count1
--   -- This ensures <leader>c is interpreted as a mapping, not literal keys
--   local keys = vim.api.nvim_replace_termcodes('<leader>ciw*', true, true, true)
--   for _ = 1, count do
--     vim.api.nvim_feedkeys(keys, 'm', false)
--   end
-- end, { desc = 'Run <leader>ciw* count times (recursively)' })
