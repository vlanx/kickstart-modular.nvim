local function gh(repo) return 'https://github.com/' .. repo end

-- Useful plugin to show you pending keybinds.
vim.pack.add { gh 'folke/which-key.nvim' }
-- Not needed for the first screen: set up right after it is drawn (see `lua/defer.lua`).
require('defer').later(function()
  require('which-key').setup {
    win = {
      -- Don't allow the popup to overlap with the cursor
      no_overlap = true,
      border = 'single',
      padding = { 1, 2 }, -- extra window padding [top/bottom, right/left]
      title = true,
      title_pos = 'center',
      zindex = 1000,
    },
    plugins = {
      spelling = {
        enabled = true,
        suggestions = 20,
      },
    },
    -- Delay between pressing a key and opening which-key (milliseconds)
    delay = 0,
    icons = { mappings = vim.g.have_nerd_font },
    -- Document existing key chains
    spec = {
      { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
      { '<leader>t', group = '[T]oggle' },
      { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } }, -- Enable gitsigns recommended keymaps first
      { 'gr', group = 'LSP Actions', mode = { 'n' } },
    },
  }
end)

-- vim: ts=2 sts=2 sw=2 et
