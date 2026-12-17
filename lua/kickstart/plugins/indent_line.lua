-- Add indentation guides even on blank lines

-- Enable `lukas-reineke/indent-blankline.nvim`
-- See `:help ibl`
vim.pack.add { 'https://github.com/lukas-reineke/indent-blankline.nvim' }
-- Not needed for the first screen: set up right after it is drawn (see `lua/defer.lua`).
require('defer').later(function()
  require('ibl').setup {
    indent = {
      char = '▏',
    },
  }
end)
