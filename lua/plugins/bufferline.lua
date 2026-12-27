local c = require("config.palette")

local function close_file(buf)
  if vim.bo[buf].buftype ~= "" or vim.bo[buf].modified then
    vim.notify("Skipped special or modified buffer " .. buf, vim.log.levels.WARN)
    return
  end
  Snacks.bufdelete(buf)
end

return {
  lazy = false,
  "akinsho/bufferline.nvim",
  keys = {
    { "<leader>bd", function() close_file(vim.api.nvim_get_current_buf()) end, desc = "Close saved buffer" },
    { "<leader>bi", "<cmd>BufferLineTogglePin<CR>", desc = "Pin or unpin buffer" },
    { "<leader>b<", "<cmd>BufferLineMovePrev<CR>", desc = "Move buffer left" },
    { "<leader>b>", "<cmd>BufferLineMoveNext<CR>", desc = "Move buffer right" },
    { "<Tab>", "<cmd>BufferLineCycleNext<CR>", mode = "n", silent = true, desc = "Next buffer" },
    { "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", mode = "n", silent = true, desc = "Previous buffer" },
    { "<leader>bc", "<cmd>BufferLinePickClose<CR>", mode = "n", silent = true, desc = "Pick buffer to close" },
    { "<leader>bC", "<cmd>BufferLineCloseRight<CR>", mode = "n", silent = true, desc = "Close saved buffers to the right" },
    { "<leader>bn", "<cmd>BufferLineCycleNext<CR>", mode = "n", silent = true, desc = "Next buffer" },
    { "<leader>bp", "<cmd>BufferLineCyclePrev<CR>", mode = "n", silent = true, desc = "Previous buffer" },
    { "<leader>bs", "<cmd>BufferLineSortByTabs<CR>", mode = "n", silent = true, desc = "Sort buffers by tabs" },
  },
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons",
  opts = {
    highlights = {
      fill = { bg = c.rail },
      background = { fg = c.muted, bg = c.rail },
      buffer_visible = { fg = c.text, bg = c.surface },
      buffer_selected = { fg = c.text, bg = c.selected, bold = true, italic = false },
      indicator_selected = { fg = c.lavender, bg = c.selected },
      modified = { fg = c.peach, bg = c.rail },
      modified_selected = { fg = c.peach, bg = c.selected },
      separator = { fg = c.rail, bg = c.rail },
      tab_selected = { fg = c.rail, bg = c.lavender },
      offset_separator = { fg = c.edge, bg = c.rail },
    },
    options = {
      custom_filter = function(buf) return vim.bo[buf].buftype ~= "terminal" end,
      separator_style = { " ", " " },
      modified_icon = "●",
      show_tab_indicators = false,
      close_command = close_file,
      right_mouse_command = close_file,
      middle_mouse_command = close_file,
      indicator = { style = "icon", icon = "●" },
      max_name_length = 18,
      show_close_icon = false,
      show_buffer_close_icons = false,
      diagnostics = "nvim_lsp",
      offsets = {
        {
          filetype = "neo-tree",
          text = "󰙅  Files",
          separator = true,
          padding = 1,
        },
      },
    },
  },
}
