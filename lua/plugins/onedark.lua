return {
  "navarasu/onedark.nvim",
  lazy = false,
  priority = 1100,
  opts = {
    transparent = false,
    highlights = {
      RenderMarkdownTitle = { fg = "#e6edf3", fmt = "bold" },
      -- Treesitter colors table header cells independently of the rendered borders.
      ["@markup.heading.markdown"] = { link = "RenderMarkdownHeading" },
      ["@markup.quote.markdown"] = { fg = "$light_grey", fmt = "italic" },
      RenderMarkdownHeading = { fg = "$fg", fmt = "bold" },
    },
  },
  config = function(_, opts)
    require("onedark").setup(opts)
    require("onedark").load()
  end,
}
