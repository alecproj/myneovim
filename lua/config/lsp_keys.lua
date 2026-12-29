local map = vim.keymap.set
local function opts(desc, extra)
  return vim.tbl_extend("force", {
    noremap = true,
    silent = true,
    desc = desc,
  }, extra or {})
end

map("n", "<leader>ld", vim.diagnostic.setloclist, opts("Diagnostics to location list"))
map("n", "<leader>lD", vim.diagnostic.open_float, opts("Open diagnostic float"))

map("n", "[d", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, opts("Previous diagnostic"))

map("n", "]d", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, opts("Next diagnostic"))

return function(buf)
  local lsp_opts = function(desc)
    return opts(desc, { buffer = buf })
  end

  map("n", "gD", vim.lsp.buf.declaration, lsp_opts("Go to declaration"))
  map("n", "K", vim.lsp.buf.hover, lsp_opts("Hover documentation"))
  map("n", "gi", vim.lsp.buf.implementation, lsp_opts("Go to implementation"))
  map("n", "<C-k>", vim.lsp.buf.signature_help, lsp_opts("Signature help"))

  map("n", "<leader>ln", vim.lsp.buf.rename, lsp_opts("Rename symbol"))
  map({ "n", "v" }, "<leader>la", vim.lsp.buf.code_action, lsp_opts("Code action"))
  map("n", "gy", vim.lsp.buf.type_definition, lsp_opts("Go to type definition"))
  map("n", "<leader>li", vim.lsp.buf.incoming_calls, lsp_opts("Incoming calls"))
  map("n", "<leader>lo", vim.lsp.buf.outgoing_calls, lsp_opts("Outgoing calls"))
  map("n", "<leader>fS", function()
    require("telescope.builtin").lsp_dynamic_workspace_symbols()
  end, lsp_opts("Workspace symbols"))
  if vim.tbl_contains({ "c", "cpp" }, vim.bo[buf].filetype) then
    map("n", "<leader>lh", "<cmd>LspClangdSwitchSourceHeader<CR>", lsp_opts("Switch source/header"))
  end

  map("n", "<leader>fs", function()
    require("telescope.builtin").lsp_document_symbols()
  end, lsp_opts("Document symbols"))
  local function definition()
    require("telescope.builtin").lsp_definitions()
  end
  map("n", "gd", definition, lsp_opts("Go to definition"))
  map("n", "<leader>gd", definition, lsp_opts("Go to definition"))
  map("n", "grr", function()
    require("telescope.builtin").lsp_references()
  end, lsp_opts("Go to references"))
end
