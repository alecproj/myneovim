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
      icons = { "" },
      backgrounds = { "RenderMarkdownTitle", "RenderMarkdownHeading" },
    },
    code = {
      language = false,
      border = "hide",
      left_pad = 2,
      right_pad = 2,
    },
    bullet = { icons = { "•" }, highlight = "Normal" },
    checkbox = {
      unchecked = { icon = "[ ]", highlight = "Normal" },
      custom = { todo = { rendered = "[-]", highlight = "Normal" } },
      checked = { icon = "[x]", highlight = "Normal" },
    },
    quote = { icon = "│", highlight = "Comment" },
    link = { enabled = false },
    pipe_table = {
      style = "normal",
      cell = "trimmed",
      alignment_indicator = "─",
      head = "RenderMarkdownHeading",
      row = "Normal",
    },
  },
  config = function(_, opts)
    local markdown = require("render-markdown")
    -- Keep GitHub alerts readable without the per-type glyphs and colors.
    opts.callout = vim.tbl_map(function(alert)
      return { rendered = alert.raw, highlight = "Normal" }
    end, markdown.default.callout)
    markdown.setup(opts)
  end,
  keys = {
    {
      "<leader>mr",
      "<cmd>RenderMarkdown buf_toggle<CR>",
      desc = "Toggle Markdown rendering in buffer",
    },
  },
}
