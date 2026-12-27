-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Indents
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true

-- Mouse
vim.opt.mouse = "a"
vim.opt.mousefocus = true

-- Terminal/colors
vim.opt.termguicolors = true

-- Diagnostic signs
vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "",
      [vim.diagnostic.severity.WARN] = "",
      [vim.diagnostic.severity.INFO] = "",
      [vim.diagnostic.severity.HINT] = "󰌵",
    },
  },
})
