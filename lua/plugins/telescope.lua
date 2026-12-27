return {
  "nvim-telescope/telescope.nvim",
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<CR>", mode = "n", silent = true, desc = "Find files" },
    {
      "<leader>fg",
      "<cmd>Telescope live_grep<CR>",
      mode = "n",
      silent = true,
      desc = "Live grep",
    },
    {
      "<leader>fw",
      "<cmd>Telescope grep_string<CR>",
      mode = "n",
      silent = true,
      desc = "Grep word under cursor",
    },
    {
      "<leader>fb",
      "<cmd>Telescope buffers<CR>",
      mode = "n",
      silent = true,
      desc = "Find buffers",
    },
    {
      "<leader>fh",
      "<cmd>Telescope help_tags<CR>",
      mode = "n",
      silent = true,
      desc = "Help tags",
    },
    {
      "<leader>bb",
      "<cmd>Telescope buffers<CR>",
      mode = "n",
      silent = true,
      desc = "Find buffers",
    },
  },
  dependencies = { "nvim-lua/plenary.nvim" },
  lazy = true,
  cmd = "Telescope",
  opts = {
    defaults = {
      preview = {
        treesitter = true,
      },
    },
  },
}
