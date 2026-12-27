return {
  "Wansmer/langmapper.nvim",
  lazy = false,
  priority = 1001,
  config = function()
    require("langmapper").setup({})
  end,
}
