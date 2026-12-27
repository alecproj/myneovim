return {
  "nvim-neo-tree/neo-tree.nvim",
  keys = {
    { "<leader>fe", "<cmd>Neotree float<CR>", mode = "n", silent = true, desc = "Neo-tree float" },
    { "<leader>fE", "<cmd>Neotree toggle left<CR>", mode = "n", silent = true, desc = "Neo-tree left" },
  },
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  opts = {
    popup_border_style = "rounded",
    source_selector = {
      winbar = true,
      statusline = false,
    },
    filesystem = {
      filtered_items = {
        hide_dotfiles = false,
        hide_gitignored = false,
        hide_hidden = false,
      },
    },
  },
}
