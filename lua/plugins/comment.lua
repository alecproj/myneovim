return {
  "terrortylor/nvim-comment",
  lazy = false,
  keys = {
    { "<leader>cl", "<Cmd>set operatorfunc=CommentOperator<CR>g@l", desc = "Comment line" },
    { "<leader>c", "<Cmd>set operatorfunc=CommentOperator<CR>g@", desc = "Comment motion" },
    { "<leader>c", ":<C-u>call CommentOperator(visualmode())<CR>", mode = "x", desc = "Comment selection" },
    {
      "ic",
      "<Cmd>lua require('nvim_comment').select_comment_chunk()<CR>",
      mode = { "x", "o" },
      desc = "Comment chunk",
    },
  },
  config = function()
    require("nvim_comment").setup({ create_mappings = false })
  end,
}
