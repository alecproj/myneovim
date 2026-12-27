return {
  "akinsho/toggleterm.nvim",
  lazy = false,
  keys = {
    { "<leader>tf", "<cmd>ToggleTerm direction=float<CR>", mode = "n", silent = true, desc = "Toggle terminal float" },
    {
      "<leader>th",
      "<cmd>ToggleTerm direction=horizontal<CR>",
      mode = "n",
      silent = true,
      desc = "Toggle terminal horizontal",
    },
  },
  version = "*",
  opts = {
    open_mapping = [[<C-\>]],
  },
}
