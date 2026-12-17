-- Add indentation guides even on blank lines
--  See `:help ibl`
vim.pack.add { 'https://github.com/lukas-reineke/indent-blankline.nvim' }

require('ibl').setup {
  indent = {
    char = '▏',
  },
}

-- vim: ts=2 sts=2 sw=2 et
