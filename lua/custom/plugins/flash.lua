-- Jump anywhere on screen with a couple of keystrokes
vim.pack.add { 'https://github.com/folke/flash.nvim' }

-- Not needed for the first screen: set up right after it is drawn (see `lua/defer.lua`).
require('defer').later(function()
  ---@diagnostic disable-next-line: missing-fields
  require('flash').setup {
    modes = { search = { enabled = false } },
  }
end)

vim.keymap.set({ 'n', 'x', 'o' }, 's', function() require('flash').jump() end, { desc = 'Flash' })
vim.keymap.set({ 'n', 'x', 'o' }, 'S', function() require('flash').treesitter() end, { desc = 'Flash Treesitter' })
vim.keymap.set('o', 'r', function() require('flash').remote() end, { desc = 'Remote Flash' })
vim.keymap.set({ 'o', 'x' }, 'R', function() require('flash').treesitter_search() end, { desc = 'Treesitter Search' })
vim.keymap.set('c', '<c-s>', function() require('flash').toggle() end, { desc = 'Toggle Flash Search' })

-- vim: ts=2 sts=2 sw=2 et
