return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  lazy = false,
  config = function()
    require("nvim-treesitter").setup()

    vim.api.nvim_create_user_command("InstallParsers", function()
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
    end, { desc = "Install project Treesitter parsers" })

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("ProjectTreesitter", {}),
      callback = function(ev)
        local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
        if not lang or lang == "latex" then
          return
        end
        local ok, available = pcall(vim.treesitter.language.add, lang)
        if ok and available then
          vim.treesitter.start(ev.buf, lang)
        end
      end,
    })
  end,
}
