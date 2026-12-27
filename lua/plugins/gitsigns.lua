return {
  "lewis6991/gitsigns.nvim",
  lazy = false,
  keys = {
    { "<leader>gn", "<cmd>Gitsigns nav_hunk next target=all<CR>", mode = "n", silent = true, desc = "Next git hunk" },
    { "<leader>gN", "<cmd>Gitsigns nav_hunk prev target=all<CR>", mode = "n", silent = true, desc = "Previous git hunk" },
    { "<leader>gb", "<cmd>Gitsigns blame_line<CR>", mode = "n", silent = true, desc = "Git blame line" },
    { "<leader>gr", function()
      if vim.bo.modified then
        return vim.notify("Save edits before resetting a hunk", vim.log.levels.WARN)
      end
      if vim.fn.confirm("Reset current hunk?", "&Reset\n&Cancel", 2) == 1 then
        require("gitsigns").reset_hunk()
      end
    end, desc = "Confirm reset of saved hunk" },
    { "<leader>gs", "<cmd>Gitsigns stage_hunk<CR>", desc = "Stage or unstage current hunk" },
    { "<leader>gd", "<cmd>Gitsigns diffthis<CR>", desc = "Diff file against index" },
    { "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>", mode = "n", silent = true, desc = "Preview git hunk" },
  },
  config = function()
    require("gitsigns").setup({
      signs_staged_enable = true,
      preview_config = { border = "rounded" },
    })
  end,
}
