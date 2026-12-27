return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    notifier = { enabled = true },
    input = { enabled = true, win = { border = "rounded" } },
    indent = {
      enabled = true,
      indent = { only_current = true },
      animate = { enabled = false },
      scope = { enabled = true },
    },
    bigfile = { enabled = true },
    bufdelete = { enabled = true },
  },
}
