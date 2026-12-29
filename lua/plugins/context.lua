return {
  "nvim-treesitter/nvim-treesitter-context",
  event = "BufReadPost",
  keys = {
    {
      "<leader>lc",
      function()
        require("treesitter-context").toggle()
      end,
      desc = "Toggle code context",
    },
  },
  opts = { max_lines = 3 },
}
