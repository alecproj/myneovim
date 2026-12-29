return {
  "mfussenegger/nvim-dap-python",
  ft = "python",
  config = function()
    require("config.python").setup()
  end,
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
