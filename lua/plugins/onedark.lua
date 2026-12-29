local c = require("config.palette")

return {
  "navarasu/onedark.nvim",
  lazy = false,
  priority = 1100,
  opts = {
    transparent = true,
    style = 'darker',
    colors = {
      fg = c.text,
      grey = c.grey, 
    },
    highlights = {
      NormalFloat = { bg = "NONE" },
      FloatBorder = { fg = c.lavender, bg = "NONE" },
      NeoTreeFloatTitle = { fg = c.lavender },
      NeoTreeTabInactive = { fg = "$grey", bg = "NONE" },
      NeoTreeTabActive = { fg = "$fg", bg = "NONE" },
      NeoTreeDirectoryName = { fg = c.blue },
      NeoTreeDirectoryIcon = { fg = c.blue },
      NeoTreeTabSeparatorInactive = { fg = "$grey", bg = "NONE" },
      NeoTreeTabSeparatorActive = { fg = "$grey", bg = "NONE" },
    },
  },
  config = function(_, opts)
    require("onedark").setup(opts)
    require("onedark").load()
  end,
}
