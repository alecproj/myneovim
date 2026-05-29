return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  lazy = false,
  enabled = true,
  config = function()
    require("nvim-treesitter").setup()

    require("nvim-treesitter").install({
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
    })

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        if vim.bo[args.buf].filetype == "latex" then
          return
        end

        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
