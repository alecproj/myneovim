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
    sign = { enabled = false },
    heading = {
      position = "inline",
      icons = { "◆ ", "◇ ", "✦ ", "✧ ", "· ", "· " },
      width = "block",
      left_pad = 1,
      right_pad = 2,
      backgrounds = { "RenderMarkdownH1Bg", "RenderMarkdownH2Bg", "RenderMarkdownH3Bg" },
      foregrounds = { "RenderMarkdownH1", "RenderMarkdownH2", "RenderMarkdownH3" },
    },
    code = {
      width = "block",
      border = "hide",
      language_pad = 1,
      language_border = " ",
      left_pad = 2,
      right_pad = 2,
      inline_pad = 1,
      min_width = 28,
    },
    bullet = { icons = { "•", "◦", "–" } },
    checkbox = {
      unchecked = { icon = "󰄱 " },
      checked = { icon = "󰱒 " },
    },
    quote = { icon = "❯" },
    pipe_table = { preset = "round", cell = "trimmed", padding = 1 },
  },
  keys = {
    {
      "<leader>mr",
      "<cmd>RenderMarkdown buf_toggle<CR>",
      desc = "Toggle Markdown rendering in buffer",
    },
  },
}
