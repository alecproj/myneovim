return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  lazy = false,
  opts = {
    enabled = false,
    latex = { enabled = false },
    yaml = { enabled = false },
    render_modes = true,
  },
  keys = {
    {
      "<leader>mr",
      "<cmd>RenderMarkdown toggle<CR>",
      desc = "Toggle Markdown rendering",
    },
  },
}
