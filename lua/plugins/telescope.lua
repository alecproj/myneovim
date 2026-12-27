local function recent_files()
  local opts = { sort_mru = true, bufnr_width = #tostring(vim.fn.bufnr("$")) }
  local entry = require("telescope.make_entry").gen_from_buffer(opts)
  opts.entry_maker = function(item)
    if vim.bo[item.bufnr].buftype == "" and item.info.name ~= "" then
      return entry(item)
    end
  end
  require("telescope.builtin").buffers(opts)
end

return {
  "nvim-telescope/telescope.nvim",
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<CR>", mode = "n", silent = true, desc = "Find files" },
    {
      "<leader>fg",
      "<cmd>Telescope live_grep<CR>",
      mode = "n",
      silent = true,
      desc = "Live grep",
    },
    {
      "<leader>fw",
      "<cmd>Telescope grep_string<CR>",
      mode = "n",
      silent = true,
      desc = "Grep word under cursor",
    },
    {
      "<leader>fb",
      recent_files,
      mode = "n",
      silent = true,
      desc = "Recent file buffers (MRU)",
    },
    {
      "<leader>fh",
      "<cmd>Telescope help_tags<CR>",
      mode = "n",
      silent = true,
      desc = "Help tags",
    },
    {
      "<leader>bb",
      recent_files,
      mode = "n",
      silent = true,
      desc = "Recent file buffers (MRU)",
    },
  },
  dependencies = { "nvim-lua/plenary.nvim" },
  lazy = true,
  cmd = "Telescope",
  opts = {
    defaults = {
      layout_config = { horizontal = { preview_cutoff = 90 } },
      preview = {
        treesitter = true,
      },
    },
  },
}
