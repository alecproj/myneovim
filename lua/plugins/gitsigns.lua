return {
  "lewis6991/gitsigns.nvim",
  lazy = false,
  keys = {
    { "<leader>gn", "<cmd>Gitsigns next_hunk<CR>", mode = "n", silent = true, desc = "Next git hunk" },
    { "<leader>gN", "<cmd>Gitsigns prev_hunk<CR>", mode = "n", silent = true, desc = "Previous git hunk" },
    { "<leader>gb", "<cmd>Gitsigns blame_line<CR>", mode = "n", silent = true, desc = "Git blame line" },
    { "<leader>gr", "<cmd>Gitsigns reset_hunk<CR>", mode = "n", silent = true, desc = "Reset git hunk" },
    { "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>", mode = "n", silent = true, desc = "Preview git hunk" },
  },
  config = function()
    require("gitsigns").setup()
  end,
}
