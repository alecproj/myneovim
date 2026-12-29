return {
  "stevearc/conform.nvim",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>lf",
      function()
        require("conform").format({ async = true, lsp_format = "never" }, function(err)
          if err then
            vim.notify(tostring(err), vim.log.levels.WARN)
          end
        end)
      end,
      desc = "Format buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      c = { "clang_format" },
      cpp = { "clang_format" },
      python = { "ruff_format" },
      lua = { "stylua" },
      dart = { "dart_format" },
    },
  },
}
