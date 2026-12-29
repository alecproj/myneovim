return {
  "stevearc/aerial.nvim",
  keys = {
    { "<leader>fo", "<cmd>AerialToggle<CR>", desc = "Toggle file outline" },
  },
  opts = { backends = { "lsp", "treesitter" } },
}
