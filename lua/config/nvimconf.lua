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
vim.opt.winborder = "rounded"
vim.opt.showmode = false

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

local function escape(str)
  local escape_chars = [[;,."|\]]
  return vim.fn.escape(str, escape_chars)
end

-- Safe ЙЦУКЕН mapping for letters only.
-- Do not map ASCII punctuation here: it breaks core Vim keys like :, ., ,, /, ?, ;.
local en = [[qwertyuiop[]asdfghjkl;'zxcvbnm,.]]
local ru = [[йцукенгшщзхъфывапролджэячсмитьбю]]

local en_shift = [[QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>]]
local ru_shift = [[ЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ]]

vim.opt.langmap = vim.fn.join({
  escape(ru_shift) .. ";" .. escape(en_shift),
  escape(ru) .. ";" .. escape(en),
}, ",")
