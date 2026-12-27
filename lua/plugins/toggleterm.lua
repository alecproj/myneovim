local function toggle(direction)
  return function()
    require("toggleterm").toggle(vim.v.count1, nil, nil, direction)
  end
end

return {
  "akinsho/toggleterm.nvim",
  version = "*",
  cmd = { "ToggleTerm", "TermSelect", "ToggleTermSetName", "TermExec" },
  keys = {
    { "<leader>tf", toggle("float"), desc = "Toggle terminal float by count" },
    { "<leader>th", toggle("horizontal"), desc = "Toggle terminal split by count" },
    { "<leader>ts", "<cmd>TermSelect<CR>", desc = "Select terminal by name" },
    { "<leader>tn", "<cmd>ToggleTermSetName<CR>", desc = "Name terminal" },
    { "<F2>", [[<C-\><C-n>]], mode = "t", desc = "Enter terminal Normal mode" },
    { "<F3>", function()
      local _, term = require("toggleterm.terminal").identify()
      if term then
        term:close()
        if vim.bo.buftype ~= "terminal" then
          vim.schedule(vim.cmd.stopinsert)
        end
      end
    end, mode = { "t", "n" }, desc = "Hide ToggleTerm" },
  },
  opts = {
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
