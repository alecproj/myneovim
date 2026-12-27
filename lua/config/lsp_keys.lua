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
  map("n", "<leader>lf", function()
    vim.lsp.buf.format({ async = true })
  end, lsp_opts("Format buffer"))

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
