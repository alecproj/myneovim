local function current()
  local _, term = require("toggleterm.terminal").identify()
  return term
end

local function hide()
  current():close()
  vim.schedule(function()
    if vim.bo.buftype ~= "terminal" then
      vim.cmd.stopinsert()
    end
  end)
end

local function replace(term)
  local active = current()
  if term:is_open() then
    term:focus()
  else
    active:close()
    term:open(nil, active.direction)
  end
  -- Closing the previous window queues stopinsert in ToggleTerm.
  vim.schedule(function()
    if term:is_focused() then
      vim.cmd.startinsert()
    end
  end)
end

local function cycle(step)
  return function()
    local terms = require("toggleterm.terminal").get_all()
    local active = current()
    for i, term in ipairs(terms) do
      if term == active and #terms > 1 then
        return replace(terms[(i - 1 + step) % #terms + 1])
      end
    end
  end
end

return function(buf)
  local function map(key, action, desc, mode)
    vim.keymap.set(mode or { "t", "n" }, key, action, { buffer = buf, desc = desc })
  end

  map("<F2>", [[<C-\><C-n>]], "Enter terminal Normal mode", "t")
  map([[<C-\>]], hide, "Hide ToggleTerm", "t")
  map("<F3>", hide, "Hide ToggleTerm")
  map("<F4>", function()
    replace(require("toggleterm.terminal").Terminal:new())
  end, "New terminal")
  map("<F6>", cycle(1), "Next terminal")
  map("<S-F6>", cycle(-1), "Previous terminal")
  map("<F8>", function()
    local term = current()
    if vim.fn.confirm("Stop terminal " .. term.id .. " and its process?", "&Stop\n&Cancel", 2) == 1 then
      term:shutdown()
      vim.schedule(vim.cmd.stopinsert)
    end
  end, "Confirm terminal shutdown")
end
