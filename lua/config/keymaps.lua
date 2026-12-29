local map = vim.keymap.set

local function opts(desc, extra)
  return vim.tbl_extend("force", {
    noremap = true,
    silent = true,
    desc = desc,
  }, extra or {})
end

local function cmd(command)
  return "<cmd>" .. command .. "<CR>"
end

-- ============================================================================
-- Core
-- ============================================================================

map("n", "<leader>w", cmd("w"), opts("Save file"))
map("n", "<leader>q", cmd("q"), opts("Quit window"))
map("n", "<leader>W", cmd("wq"), opts("Save and quit"))
map("n", "<leader>h", cmd("nohlsearch"), opts("Clear search highlight"))

map("i", "jj", "<Esc>", opts("Exit insert mode"))

-- Keep the jumplist on terminals that distinguish Ctrl-I from Tab.
map("n", "<C-I>", "<Tab>", opts("Jump forward"))

-- Clipboard
map("v", "<leader>y", '"+y', opts("Yank to system clipboard"))
map("n", "<leader>p", '"+p', opts("Paste from system clipboard"))

map("n", "<C-h>", [[<C-w>h]], opts("Window left"))
map("n", "<C-l>", [[<C-w>l]], opts("Window right"))

require("config.keymap_cheatsheet").setup()

map("n", "<leader>/", function()
  require("config.keymap_cheatsheet").open()
end, opts("Open keymap cheatsheet"))

local function translate(from, to, prompt)
  return function()
    require("config.translate").translate(from, to, prompt)
  end
end

map({ "n", "x" }, "<leader>ue", translate("ru", "en"), opts("Translate RU to EN"))
map({ "n", "x" }, "<leader>ur", translate("en", "ru"), opts("Translate EN to RU"))
map("n", "<leader>uE", translate("ru", "en", true), opts("Enter phrase RU to EN"))
map("n", "<leader>uR", translate("en", "ru", true), opts("Enter phrase EN to RU"))
map("n", "<leader>ux", function()
  require("config.translate").cancel()
end, opts("Cancel translation"))
