local function gh(repo) return 'https://github.com/' .. repo end

-- [[ mini.nvim ]]
--  A collection of various small independent plugins/modules
vim.pack.add { gh 'nvim-mini/mini.nvim' }

-- If a nerd font is available, load the icons module for pretty icons in various plugins.
if vim.g.have_nerd_font then
  require('mini.icons').setup()
  -- Used for backwards compatibility with plugins that require `nvim-web-devicons` (e.g. telescope.nvim)
  MiniIcons.mock_nvim_web_devicons()
end

-- Text objects, surround and move are not needed for the first screen: set up right after it is drawn.
-- (Icons above and the statusline below load immediately: they are part of what you see.)
require('defer').later(function()
  -- Better Around/Inside textobjects
  --
  -- Examples:
  --  - va)  - [V]isually select [A]round [)]paren
  --  - yiiq - [Y]ank [I]nside [I]+1 [Q]uote
  --  - ci'  - [C]hange [I]nside [']quote
  require('mini.ai').setup {
    -- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
    mappings = {
      around_next = 'aa',
      inside_next = 'ii',
    },
    n_lines = 500,
  }

  -- Add/delete/replace surroundings (brackets, quotes, etc.)
  --
  -- - gsaiw) - [G]o [S]urround [A]dd [I]nner [W]ord [)]Paren
  -- - gsd'   - [G]o [S]urround [D]elete [']quotes
  -- - gsr)'  - [G]o [S]urround [R]eplace [)] [']
  require('mini.surround').setup {
    mappings = {
      add = 'gsa',
      delete = 'gsd',
      find = 'gsf',
      find_left = 'gsF',
      highlight = 'gsh',
      replace = 'gsr',

      suffix_last = 'l',
      suffix_next = 'n',
    },
  }

  -- Move text or whole sections of text up/down/left/right
  --  Uses CTRL+hjkl instead of the default ALT+hjkl
  require('mini.move').setup {
    mappings = {
      -- Move visual selection in Visual mode
      left = '<C-h>',
      right = '<C-l>',
      down = '<C-j>',
      up = '<C-k>',

      -- Move current line in Normal mode
      line_left = '<C-h>',
      line_right = '<C-l>',
      line_down = '<C-j>',
      line_up = '<C-k>',
    },
  }
end)

-- Simple and easy statusline.
--  You could remove this setup call if you don't like it,
--  and try some other statusline plugin
require('mini.statusline').setup { use_icons = vim.g.have_nerd_font }

-- ... and there is more!
--  Check out: https://github.com/nvim-mini/mini.nvim

-- vim: ts=2 sts=2 sw=2 et
