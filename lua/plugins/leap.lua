return {
  lazy = false,
  url = "https://codeberg.org/andyg/leap.nvim",
  keys = {
    { "s", "<Plug>(leap-forward)", mode = { "n", "x", "o" }, silent = true, desc = "Leap forward" },
    { "S", "<Plug>(leap-backward)", mode = { "n", "x", "o" }, silent = true, desc = "Leap backward" },
    { "gs", "<Plug>(leap-from-window)", mode = { "n", "x", "o" }, silent = true, desc = "Leap from window" },
  },
}
