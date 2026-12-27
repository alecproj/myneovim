-- Basic options must be loaded before lazy.nvim/plugins.
require("config.nvimconf")

-- Leader should exist before plugin specs/keymaps.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.lazy")
require("config.keymaps")
-- lazy registers key handlers before langmapper wraps vim.keymap.set.
require("langmapper").automapping({ global = true, buffer = false })
