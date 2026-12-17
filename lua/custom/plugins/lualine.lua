-- Statusline. Disabled (mini.statusline is used instead): uncomment
-- `require 'custom.plugins.lualine'` in `lua/plugins.lua` and drop mini.statusline to use it.
-- Icons come from mini.icons, which mocks `nvim-web-devicons`.
vim.pack.add { 'https://github.com/nvim-lualine/lualine.nvim' }

require('lualine').setup {
  options = {
    -- theme = 'custom_rose_pine',
    -- theme = 'custom_gruvbox_minimal_hard',
    theme = 'gruvbox',
    component_separators = { left = '', right = '' },
    section_separators = { left = '', right = '' },
  },
}

-- vim: ts=2 sts=2 sw=2 et
