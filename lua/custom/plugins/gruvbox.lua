-- Colorscheme. Required first in `lua/plugins.lua` so everything after it sees the final highlights.
vim.pack.add {
  -- To hack on a local checkout instead, swap this for its path:
  -- { src = vim.fn.expand '~/Github/gruvbox-minimal', name = 'gruvbox-minimal' },
  { src = 'https://github.com/dybdeskarphet/gruvbox-minimal.nvim', name = 'gruvbox-minimal' },
}

require('gruvbox-minimal').setup {
  accent = 'red',
  bold_functions = false,
  semantic_highlights = true,
  transparent = false,
  theme = 'dark',
  overrides = {
    -- Type = { fg = '#83a598' }, -- Hex override
    -- ['Type'] = { link = 'WinSeparator' }, -- Link to another group
    Visual = { link = 'Substitute' },
    ['@keyword.return'] = { link = 'Function' }, -- Highlight return keyword the same as accent color

    GitSignsAddInline = { link = 'DiffTextAdd' },
    GitSignsChangeInline = { link = 'DiffText' },
    GitSignsDeleteInline = { link = 'DiffDelete' },
    GitSignsAddLnInline = { link = 'DiffTextAdd' },
    GitSignsChangeLnInline = { link = 'DiffText' },
    GitSignsDeleteLnInline = { link = 'DiffDelete' },
  },
  italic_functions = false, -- Italic functions and methods
}
vim.cmd.colorscheme 'gruvbox-minimal'

-- vim: ts=2 sts=2 sw=2 et
