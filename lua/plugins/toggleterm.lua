local c = require("config.palette")
local last_id

local function toggle(direction)
  return function()
    local terms = require("toggleterm.terminal")
    local last = terms.get(last_id)
    local id = vim.v.count > 0 and vim.v.count or (last and last.id or 1)
    require("toggleterm").toggle(id, nil, nil, direction)
  end
end

return {
  "akinsho/toggleterm.nvim",
  version = "*",
  cmd = { "ToggleTerm", "TermSelect", "ToggleTermSetName", "TermExec" },
  keys = {
    { "<leader>tf", toggle("float"), desc = "Toggle terminal float" },
    { "<leader>th", toggle("horizontal"), desc = "Toggle terminal split" },
    { "<leader>ts", "<cmd>TermSelect<CR>", desc = "Select terminal by name" },
    { "<leader>tn", "<cmd>ToggleTermSetName<CR>", desc = "Name terminal" },
    { "<leader>ta", function()
      require("toggleterm.terminal").Terminal:new():open(nil, "horizontal")
    end, desc = "Add terminal split" },
  },
  opts = {
    on_create = function(term)
      require("config.terminal_keys")(term.bufnr)
    end,
    on_open = function(term)
      -- Reuse the native tabs on floats and when moving a float back to a split.
      vim.wo[term.window].winbar = ('%%{%%v:lua.require("toggleterm.ui").winbar(%d)%%}'):format(term.id)
    end,
    on_close = function(term)
      last_id = term.id
    end,
    shade_terminals = false,
    highlights = {
      WinBarActive = { guifg = c.rail, guibg = c.lavender, gui = "bold" },
      WinBarInactive = { guifg = c.muted, guibg = c.rail },
      FloatBorder = { link = "FloatBorder" },
    },
    winbar = {
      enabled = true,
      name_formatter = function(term)
        local name = term.display_name or vim.fs.basename(vim.o.shell)
        return (" %d  %s "):format(term.id, vim.fn.strcharpart(name, 0, 15):gsub("%%", "%%%%"))
      end,
    },
    size = function(term)
      if term.direction == "horizontal" then
        return math.max(3, math.floor(vim.o.lines * 0.3))
      end
    end,
    persist_mode = false,
    float_opts = {
      border = "rounded",
      width = function() return math.floor(vim.o.columns * 0.9) end,
      height = function() return math.floor(vim.o.lines * 0.8) end,
    },
  },
}
