-- Edit the filesystem like a buffer. Icons come from mini.icons, which mocks `nvim-web-devicons`.
vim.pack.add { 'https://github.com/stevearc/oil.nvim' }

require('oil').setup {
  default_file_explorer = true,
  view_options = {
    -- Show files and directories that start with "."
    show_hidden = true,
  },
  float = {
    padding = 8,
    border = 'single',
  },
}

vim.keymap.set('n', '-', '<CMD>Oil --float<CR>', { desc = 'Open parent directory' })

-- vim: ts=2 sts=2 sw=2 et
