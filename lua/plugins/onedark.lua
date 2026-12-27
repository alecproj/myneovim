return {
  "navarasu/onedark.nvim",
  lazy = false,
  priority = 1100,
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
      NormalFloat = { bg = "$bg0", fg = "$fg" },
      FloatBorder = { fg = "$cyan", bg = "$bg0" },
      NeoTreeFloatTitle = { fg = "$red" },
      NeoTreeTabInactive = { fg = "$grey", bg = "NONE" },
      NeoTreeTabActive = { fg = "$fg", bg = "NONE" },
      NeoTreeDirectoryName = { fg = "$cyan" },
      NeoTreeDirectoryIcon = { fg = "$cyan" },
      NeoTreeTabSeparatorInactive = { fg = "$grey", bg = "NONE" },
      NeoTreeTabSeparatorActive = { fg = "$grey", bg = "NONE" },
      BufferLineSeparator = { fg = "$grey", bg = "NONE" },
      BufferLineBufferSelected = { fg = "$fg", bg = "$bg2", fmt = "bold" },
      BufferLineIndicatorSelected = { fg = "$cyan", bg = "$bg2" },
      BufferLineFill = { bg = "NONE" },
      Pmenu = { fg = "$fg", bg = "$bg0" },
      PmenuSel = { fg = "$bg0", bg = "$cyan" },
    },
  },
  config = function(_, opts)
    require("onedark").setup(opts)
    require("onedark").load()
  end,
}
