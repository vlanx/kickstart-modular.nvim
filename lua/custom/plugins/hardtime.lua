-- Break bad movement habits. Disabled: uncomment `require 'custom.plugins.hardtime'` in `lua/plugins.lua` to use it.
vim.pack.add {
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/m4xshen/hardtime.nvim',
}

require('hardtime').setup {
  max_time = 5000,
  hints = {
    ['[dcyvV][ia][%(%)]'] = {
      message = function(keys) return 'Use ' .. keys:sub(1, 2) .. 'b instead of ' .. keys end,
      length = 3,
    },
    ['[dcyvV][ia][%{%}]'] = {
      message = function(keys) return 'Use ' .. keys:sub(1, 2) .. 'B instead of ' .. keys end,
      length = 3,
    },
  },
}

-- vim: ts=2 sts=2 sw=2 et
