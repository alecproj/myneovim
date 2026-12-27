return { -- This plugin
  "Zeioth/compiler.nvim",
  keys = {
    { "<leader>to", "<cmd>CompilerOpen<CR>", mode = "n", silent = true, desc = "Compiler open" },
    { "<leader>tr", "<cmd>CompilerRedo<CR>", mode = "n", silent = true, desc = "Compiler redo" },
    { "<leader>tt", "<cmd>CompilerToggleResults<CR>", mode = "n", silent = true, desc = "Compiler results" },
  },
  cmd = { "CompilerOpen", "CompilerToggleResults", "CompilerRedo" },
  dependencies = { "stevearc/overseer.nvim", "nvim-telescope/telescope.nvim" },
  opts = {},
}
