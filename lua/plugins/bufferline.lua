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
  opts = function()
    -- vim.api.nvim_set_hl(0, "BufferLineCustomIcon", { fg = c.blue })
    return {
      options = {
        custom_filter = function(buf) return vim.bo[buf].buftype ~= "terminal" end,
        close_command = close_file,
        right_mouse_command = close_file,
        middle_mouse_command = close_file,
        indicator = { style = "underline" },
        separator_style = { "", "" },
        max_name_length = 22,

        show_close_icon = false,
        show_buffer_close_icons = false,
        show_buffer_icons = true,
        -- get_element_icon = function(element)
        --   local icon = require("mini.icons").get("filetype", element.filetype)
        --   return icon, "BufferLineCustomIcon"
        -- end,

        diagnostics = "nvim_lsp",
        offsets = {
          {
            filetype = "neo-tree",
            text = "File Explorer",
          },
        },
      },
      highlights = {
        background = { bg = c.transperent },
        fill = { bg = c.transperent },
        buffer_selected = { bg = c.transperent, sp = c.lavender, underline = true },
        buffer_visible = { bg = c.transperent },
        close_button = { bg = c.transperent },
        close_button_selected = { bg = c.transperent, sp = c.lavender, underline = true },
        close_button_visible = { bg = c.transperent },
        duplicate = { bg = c.transperent },
        duplicate_selected = { bg = c.transperent },
        duplicate_visible = { bg = c.transperent },
        error = { bg = c.transperent },
        error_selected = { bg = c.transperent },
        error_visible = { bg = c.transperent },
        hint = { bg = c.transperent },
        hint_selected = { bg = c.transperent },
        hint_visible = { bg = c.transperent },
        indicator_selected = { bg = c.transperent, sp = c.lavender, underline = true },
        indicator_visible = { bg = c.transperent },
        info = { bg = c.transperent },
        info_selected = { bg = c.transperent },
        info_visible = { bg = c.transperent },
        modified = { bg = c.transperent, fg = c.green },
        modified_selected = { bg = c.transperent, fg = c.green },
        modified_visible = { bg = c.transperent, c.green },
        numbers = { bg = c.transperent },
        numbers_selected = { bg = c.transperent },
        numbers_visible = { bg = c.transperent },
        offset_separator = { bg = c.transperent },
        pick = { bg = c.transperent },
        pick_selected = { bg = c.transperent },
        pick_visible = { bg = c.transperent },
        separator = { bg = c.transperent },
        separator_selected = { bg = c.transperent },
        separator_visible = { bg = c.transperent },
        tab = { bg = c.transperent },
        tab_close = { bg = c.transperent },
        tab_selected = { bg = c.transperent },
        tab_separator = { bg = c.transperent },
        tab_separator_selected = { bg = c.transperent },
        trunc_marker = { bg = c.transperent },
        warning = { bg = c.transperent },
        warning_selected = { bg = c.transperent },
        warning_visible = { bg = c.transperent },
      },
    }
  end,
}
