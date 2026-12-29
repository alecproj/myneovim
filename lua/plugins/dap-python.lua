return {
  "mfussenegger/nvim-dap-python",
  keys = {
    {
      "<leader>dp",
      function()
        require("config.python").debug()
      end,
      ft = "python",
      desc = "Debug Python file",
    },
  },
  dependencies = { "mfussenegger/nvim-dap" },
}
