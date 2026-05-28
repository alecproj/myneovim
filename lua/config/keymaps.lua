-- Keymaps
--
-- Goals:
-- - keep built-in Vim motions/operators intact;
-- - group plugin actions under <leader>;
-- - add desc everywhere for which-key;
-- - keep Leap on s/S as an explicit exception.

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
map("n", "<leader>wq", cmd("wq"), opts("Save and quit"))
map("n", "<leader>h", cmd("nohlsearch"), opts("Clear search highlight"))

map("i", "jj", "<Esc>", opts("Exit insert mode"))

-- Clipboard
map("v", "<leader>y", '"+y', opts("Yank to system clipboard"))
map("n", "<leader>p", '"+p', opts("Paste from system clipboard"))

-- ============================================================================
-- LSP / Diagnostics
-- ============================================================================

map("n", "<leader>ld", vim.diagnostic.setloclist, opts("Diagnostics to location list"))
map("n", "<leader>lD", vim.diagnostic.open_float, opts("Open diagnostic float"))

map("n", "[d", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, opts("Previous diagnostic"))

map("n", "]d", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, opts("Next diagnostic"))

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(ev)
    vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

    local lsp_opts = function(desc)
      return opts(desc, { buffer = ev.buf })
    end

    map("n", "gD", vim.lsp.buf.declaration, lsp_opts("Go to declaration"))
    map("n", "K", vim.lsp.buf.hover, lsp_opts("Hover documentation"))
    map("n", "gi", vim.lsp.buf.implementation, lsp_opts("Go to implementation"))
    map("n", "<C-k>", vim.lsp.buf.signature_help, lsp_opts("Signature help"))

    map("n", "<leader>ln", vim.lsp.buf.rename, lsp_opts("Rename symbol"))
    map({ "n", "v" }, "<leader>la", vim.lsp.buf.code_action, lsp_opts("Code action"))
    map("n", "<leader>lf", function()
      vim.lsp.buf.format({ async = true })
    end, lsp_opts("Format buffer"))
  end,
})

-- ============================================================================
-- Files / Search / Telescope
-- ============================================================================

local builtin = require("telescope.builtin")

map("n", "<leader>ff", builtin.find_files, opts("Find files"))
map("n", "<leader>fg", builtin.live_grep, opts("Live grep"))
map("n", "<leader>fw", builtin.grep_string, opts("Grep word under cursor"))
map("n", "<leader>fb", builtin.buffers, opts("Find buffers"))
map("n", "<leader>fh", builtin.help_tags, opts("Help tags"))
map("n", "<leader>fs", builtin.lsp_document_symbols, opts("Document symbols"))

map("n", "gd", builtin.lsp_definitions, opts("Go to definition"))
map("n", "gr", builtin.lsp_references, opts("Go to references"))

-- Neo-tree
map("n", "<leader>fe", cmd("Neotree float"), opts("Neo-tree float"))
map("n", "<leader>fE", cmd("Neotree toggle left"), opts("Neo-tree left"))

-- ============================================================================
-- Buffers
-- ============================================================================

map("n", "<Tab>", cmd("BufferLineCycleNext"), opts("Next buffer"))
map("n", "<S-Tab>", cmd("BufferLineCyclePrev"), opts("Previous buffer"))

map("n", "<leader>bb", builtin.buffers, opts("Find buffers"))
map("n", "<leader>bc", cmd("BufferLinePickClose"), opts("Pick buffer to close"))
map("n", "<leader>bC", cmd("BufferLineCloseRight"), opts("Close buffers to the right"))
map("n", "<leader>bn", cmd("BufferLineCycleNext"), opts("Next buffer"))
map("n", "<leader>bp", cmd("BufferLineCyclePrev"), opts("Previous buffer"))
map("n", "<leader>bs", cmd("BufferLineSortByTabs"), opts("Sort buffers by tabs"))

-- ============================================================================
-- Terminal / Tasks
-- ============================================================================

map("n", "<leader>tf", cmd("ToggleTerm direction=float"), opts("Toggle terminal float"))
map("n", "<leader>th", cmd("ToggleTerm direction=horizontal"), opts("Toggle terminal horizontal"))

map("n", "<leader>to", cmd("CompilerOpen"), opts("Compiler open"))
map("n", "<leader>tr", cmd("CompilerRedo"), opts("Compiler redo"))
map("n", "<leader>tt", cmd("CompilerToggleResults"), opts("Compiler results"))

-- ============================================================================
-- Leap
-- ============================================================================

map({ "n", "x", "o" }, "s", "<Plug>(leap-forward)", opts("Leap forward"))
map({ "n", "x", "o" }, "S", "<Plug>(leap-backward)", opts("Leap backward"))
map({ "n", "x", "o" }, "gs", "<Plug>(leap-from-window)", opts("Leap from window"))

-- ============================================================================
-- LaTeX / VimTeX
-- ============================================================================

map("n", "<leader>xs", "<Plug>(vimtex-stop)", opts("VimTeX stop"))
map("n", "<leader>xS", "<Plug>(vimtex-stop-all)", opts("VimTeX stop all"))
map("n", "<leader>xk", "<Plug>(vimtex-compile-ss)", opts("VimTeX compile single-shot"))

-- ============================================================================
-- Debug / DAP
-- ============================================================================

-- Fast debug keys: no <leader> for step actions.
map("n", "<F5>", function()
  require("dap").continue()
end, opts("DAP continue"))

map("n", "<F9>", function()
  require("dap").toggle_breakpoint()
end, opts("DAP toggle breakpoint"))

map("n", "<F10>", function()
  require("dap").step_over()
end, opts("DAP step over"))

map("n", "<F11>", function()
  require("dap").step_into()
end, opts("DAP step into"))

map("n", "<F12>", function()
  require("dap").step_out()
end, opts("DAP step out"))

map("n", "<leader>dt", function()
  require("dap").terminate()
end, opts("DAP terminate"))

map("n", "<leader>dT", cmd("DapTerminateAll"), opts("DAP terminate all"))

-- Optional leader aliases for discoverability.
map("n", "<leader>dc", function()
  require("dap").continue()
end, opts("DAP continue"))

map("n", "<leader>db", function()
  require("dap").toggle_breakpoint()
end, opts("DAP toggle breakpoint"))

map("n", "<leader>do", function()
  require("dap").step_over()
end, opts("DAP step over"))

map("n", "<leader>di", function()
  require("dap").step_into()
end, opts("DAP step into"))

map("n", "<leader>dO", function()
  require("dap").step_out()
end, opts("DAP step out"))

-- ============================================================================
-- Git / Gitsigns
-- ============================================================================

map("n", "<leader>gn", cmd("Gitsigns next_hunk"), opts("Next git hunk"))
map("n", "<leader>gN", cmd("Gitsigns prev_hunk"), opts("Previous git hunk"))
map("n", "<leader>gb", cmd("Gitsigns blame_line"), opts("Git blame line"))
map("n", "<leader>gr", cmd("Gitsigns reset_hunk"), opts("Reset git hunk"))
map("n", "<leader>gp", cmd("Gitsigns preview_hunk"), opts("Preview git hunk"))

-- ============================================================================
-- AI / opencode
-- ============================================================================

map({ "n", "x" }, "<leader>aa", function()
  require("opencode").ask("@this: ", { submit = true })
end, opts("Ask opencode"))

map({ "n", "x" }, "<leader>ax", function()
  require("opencode").select()
end, opts("Execute opencode action"))

map({ "n", "t" }, "<leader>ao", function()
  require("opencode").toggle()
end, opts("Toggle opencode"))

map({ "n", "x" }, "<leader>ar", function()
  return require("opencode").operator("@this ")
end, opts("Add range to opencode", { expr = true }))

map("n", "<leader>al", function()
  return require("opencode").operator("@this ") .. "_"
end, opts("Add line to opencode", { expr = true }))

-- opencode terminal navigation
map("t", "<C-h>", [[<C-\><C-n><C-w>h]], opts("Terminal window left"))
map("n", "<C-h>", [[<C-w>h]], opts("Window left"))
map("t", "<C-l>", [[<C-\><C-n><C-w>l]], opts("Terminal window right"))
map("n", "<C-l>", [[<C-w>l]], opts("Window right"))

-- ============================================================================
-- Langmapper
-- ============================================================================

local function escape(str)
  local escape_chars = [[;,."|\]]
  return vim.fn.escape(str, escape_chars)
end

-- Full ЙЦУКЕН keyboard layout mapping for Normal/Visual/Operator-pending modes.
-- This keeps Vim commands usable while the keyboard layout is Russian.
local en = [[`1234567890-=qwertyuiop[]asdfghjkl;'zxcvbnm,./]]
local ru = [[ё1234567890-=йцукенгшщзхъфывапролджэячсмитьбю.]]

local en_shift = [[~!@#$%^&*()_+QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>?]]
local ru_shift = [[Ё!"№;%:?*()_+ЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ,]]

vim.opt.langmap = vim.fn.join({
  escape(ru_shift) .. ";" .. escape(en_shift),
  escape(ru) .. ";" .. escape(en),
}, ",")

require("langmapper").map("i", "jj", "<Esc>")

-- ============================================================================
-- Keymap cheatsheet
-- ============================================================================

require("config.keymap_cheatsheet").setup()

map("n", "<leader>/", function()
  require("config.keymap_cheatsheet").open()
end, opts("Open keymap cheatsheet"))

