return {
  "folke/todo-comments.nvim",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<leader>ft", function()
      -- todo-comments defers setup until the event loop starts on initial file read.
      vim.defer_fn(vim.cmd.TodoTelescope, 1)
    end, desc = "Find project TODO comments" },
    { "]t", function() require("todo-comments").jump_next() end, desc = "Next TODO comment" },
    { "[t", function() require("todo-comments").jump_prev() end, desc = "Previous TODO comment" },
  },
  opts = {},
}
