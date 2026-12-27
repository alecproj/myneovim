return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  lazy = false,
  enabled = true,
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
      callback = function(ev)
        local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
        if lang and lang ~= "latex" and vim.treesitter.language.add(lang) then
          vim.treesitter.start(ev.buf, lang)
        end
      end,
    })
  end,
}
