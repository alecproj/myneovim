return {
  "navarasu/onedark.nvim",
  opts = {
    transparent = true,
    lualine = {
      transparent = true,
    },
    colors = {
      fg = "#ffffff",
      grey = "#a7aab0",
    },
    highlights = {
      NormalFloat = { bg = "NONE" },
      FloatBorder = { fg = "$cyan", bg = "NONE" },
      NeoTreeFloatTitle = { fg = "$red" },
      NeoTreeTabInactive = { fg = "$grey", bg = "NONE" },
      NeoTreeTabActive = { fg = "$fg", bg = "NONE" },
      NeoTreeDirectoryName = { fg = "$cyan" },
      NeoTreeDirectoryIcon = { fg = "$cyan" },
      NeoTreeTabSeparatorInactive = { fg = "$grey", bg = "NONE" },
      NeoTreeTabSeparatorActive = { fg = "$grey", bg = "NONE" },
      BufferLineSeparator = { fg = "$grey", bg = "NONE" },
    },
  },
  config = function(_, opts)
    require("onedark").setup(opts)
    require("onedark").load()
  end,
}
