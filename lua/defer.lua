-- [[ Deferred loading ]]
--  `vim.pack` installs plugins and puts them on the runtimepath, but it has no
--  lazy-loading of its own. These helpers move a plugin's setup out of the
--  startup path:
--
--  - `later(fn)`       runs `fn` right after the first screen is drawn.
--  - `on_event(ev, fn)` runs `fn` once, the first time one of the events fires.
--  - `once(fn)`        wraps `fn` so it only ever runs once (for "load on first use").
--
--  Rule of thumb: anything that changes how the first screen looks (colorscheme,
--  treesitter, statusline, gitsigns) loads immediately; everything else waits.

local M = {}

local queue = {}

local function run(fn)
  local ok, err = pcall(fn)
  if not ok then vim.notify('[defer] ' .. tostring(err), vim.log.levels.ERROR) end
end

local function flush()
  if not queue then return end
  local pending = queue
  queue = nil
  for _, fn in ipairs(pending) do
    run(fn)
  end
end

-- With a UI, wait until it has attached and drawn. Without one (`nvim --headless`), run once startup is done.
vim.api.nvim_create_autocmd('UIEnter', { once = true, callback = function() vim.schedule(flush) end })
vim.api.nvim_create_autocmd('VimEnter', {
  once = true,
  callback = function()
    if #vim.api.nvim_list_uis() == 0 then vim.schedule(flush) end
  end,
})

---@param fn fun()
function M.later(fn)
  if queue then
    table.insert(queue, fn)
  else
    vim.schedule(function() run(fn) end)
  end
end

---@param events string|string[]
---@param fn fun()
function M.on_event(events, fn)
  vim.api.nvim_create_autocmd(events, { once = true, callback = function() run(fn) end })
end

---@generic T
---@param fn fun(): T
---@return fun(): T
function M.once(fn)
  local done, result = false, nil
  return function()
    if not done then
      done = true
      result = fn()
    end
    return result
  end
end

return M

-- vim: ts=2 sts=2 sw=2 et
