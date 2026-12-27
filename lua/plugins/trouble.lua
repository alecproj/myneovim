return {
  "folke/trouble.nvim",
  cmd = "Trouble",
  keys = {
    { "<leader>lb", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Buffer diagnostics" },
    { "<leader>lp", "<cmd>Trouble diagnostics toggle<CR>", desc = "Workspace diagnostics" },
  },
  opts = { focus = true },
}
