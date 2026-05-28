return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  build = ":TSUpdate",
  lazy = false,
  enabled = true,
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = {
        "c",
        "cpp",
        "lua",
        "python",
        "javascript",
        "markdown",
        "markdown_inline",
        "html",
        "bash",
        "query",
        "vim",
        "vimdoc",
      },
      sync_install = false,
      auto_install = false,
      highlight = {
        enable = true,
        disable = { "latex" },
      },
    })
  end,
}
