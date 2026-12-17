-- Render markdown in the buffer. Needs treesitter and mini.nvim, which `lua/plugins.lua` loads first.
vim.pack.add { 'https://github.com/MeanderingProgrammer/render-markdown.nvim' }

require('render-markdown').setup {
  file_types = { 'markdown' },
  render_modes = { 'n', 'c', 't' },
  anti_conceal = {
    enabled = true,
  },
  win_options = {
    conceallevel = { default = vim.o.conceallevel, rendered = 3 },
    concealcursor = { default = vim.o.concealcursor, rendered = '' },
  },
}

-- vim: ts=2 sts=2 sw=2 et
