return {
  lazy = false,
  "akinsho/bufferline.nvim",
  keys = {
    { "<Tab>", "<cmd>BufferLineCycleNext<CR>", mode = "n", silent = true, desc = "Next buffer" },
    { "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", mode = "n", silent = true, desc = "Previous buffer" },
    { "<leader>bc", "<cmd>BufferLinePickClose<CR>", mode = "n", silent = true, desc = "Pick buffer to close" },
    { "<leader>bC", "<cmd>BufferLineCloseRight<CR>", mode = "n", silent = true, desc = "Close buffers to the right" },
    { "<leader>bn", "<cmd>BufferLineCycleNext<CR>", mode = "n", silent = true, desc = "Next buffer" },
    { "<leader>bp", "<cmd>BufferLineCyclePrev<CR>", mode = "n", silent = true, desc = "Previous buffer" },
    { "<leader>bs", "<cmd>BufferLineSortByTabs<CR>", mode = "n", silent = true, desc = "Sort buffers by tabs" },
  },
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons",
  opts = {
    options = {
      diagnostics = "nvim_lsp",
      offsets = {
        {
          filetype = "neo-tree",
          text = "File Explorer",
          separator = true,
          padding = 1,
        },
      },
    },
  },
}
