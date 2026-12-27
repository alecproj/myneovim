return {
  "lervag/vimtex",
  keys = {
    { "<leader>xs", "<Plug>(vimtex-stop)", mode = "n", silent = true, desc = "VimTeX stop" },
    { "<leader>xS", "<Plug>(vimtex-stop-all)", mode = "n", silent = true, desc = "VimTeX stop all" },
    { "<leader>xk", "<Plug>(vimtex-compile-ss)", mode = "n", silent = true, desc = "VimTeX compile single-shot" },
  },
  lazy = false, -- we don't want to lazy load VimTeX

  init = function()
    vim.g.vimtex_compiler_latexmk_engines = { _ = "-xelatex" }
    vim.g.vimtex_view_method = "zathura"
    vim.g.vimtex_quickfix_mode = 0
  end,
}
