local function gh(repo) return 'https://github.com/' .. repo end

-- Highlight todo, notes, etc in comments
vim.pack.add { gh 'folke/todo-comments.nvim' }
-- Not needed for the first screen: set up right after it is drawn (see `lua/defer.lua`).
require('defer').later(function()
  require('todo-comments').setup { signs = false }
end)

vim.keymap.set('n', '<leader>st', function()
  require('kickstart.plugins.telescope').setup()
  vim.cmd 'TodoTelescope'
end, { desc = '[S]earch [T]odos' })

-- vim: ts=2 sts=2 sw=2 et
