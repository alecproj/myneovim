-- Line Numbers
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

-- Terminal
vim.opt.termguicolors = true

-- Diagnistic signs
vim.fn.sign_define("DiagnosticSignError",
    {text = " ", texthl = "DiagnosticSignError"})
vim.fn.sign_define("DiagnosticSignWarn",
    {text = " ", texthl = "DiagnosticSignWarn"})
vim.fn.sign_define("DiagnosticSignInfo",
    {text = " ", texthl = "DiagnosticSignInfo"})
vim.fn.sign_define("DiagnosticSignHint",
    {text = "󰌵", texthl = "DiagnosticSignHint"})

-- Transperent
-- require('transparent').clear_prefix('BufferLine')
-- require('transparent').clear_prefix('NeoTree')
-- require('transparent').clear_prefix('lualine')

-- vim.api.nvim_set_hl(0, 'BufferLineFill', { bg = 'NONE' })
-- vim.api.nvim_set_hl(0, 'BufferLineBackground', { bg = 'NONE' })
-- vim.api.nvim_set_hl(0, 'BufferLineBufferVisible', { bg = 'NONE' })
-- vim.api.nvim_set_hl(0, 'BufferLineBufferSelected', { bg = 'NONE' })
