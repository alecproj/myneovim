return {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = { "MunifTanjim/nui.nvim" },
  opts = {
    cmdline = {
      format = {
        cmdline = { icon = " ", title = " Command " },
        lua = { title = " Lua " },
        help = { title = " Help " },
        filter = { title = " Shell " },
      },
    },
    views = {
      cmdline_popup = {
        position = { row = 3, col = "50%" },
        size = { min_width = 42, width = "auto", height = "auto" },
        border = { style = "rounded", padding = { 0, 1 } },
      },
    },
    presets = { bottom_search = true },
    messages = { enabled = false },
    notify = { enabled = false },
    popupmenu = { enabled = false },
    lsp = {
      progress = { enabled = false },
      message = { enabled = false },
      hover = { enabled = false },
      signature = { enabled = false },
    },
  },
}
