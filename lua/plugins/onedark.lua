return {
  "navarasu/onedark.nvim",
  lazy = false,
  priority = 1100,
  opts = { transparent = false },
  config = function(_, opts)
    require("onedark").setup(opts)
    require("onedark").load()
  end,
}
