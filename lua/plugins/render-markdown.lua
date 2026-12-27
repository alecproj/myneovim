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
    render_modes = { "n" },
  },
  keys = {
    {
      "<leader>mr",
      "<cmd>RenderMarkdown buf_toggle<CR>",
      desc = "Toggle Markdown rendering in buffer",
    },
  },
}
