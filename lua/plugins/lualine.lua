local function tag()
  local grapple = package.loaded.grapple
  if grapple and vim.bo.buftype == "" and vim.api.nvim_buf_get_name(0) ~= "" then
    local index = grapple.name_or_index({ buffer = 0 })
    return index and ("★ " .. index) or ""
  end
  return ""
end

return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      theme = "onedark",
      section_separators = "",
      component_separators = "",
      globalstatus = true,
    },
    sections = {
      lualine_a = { { "mode", fmt = function(mode) return mode:sub(1, 1) end } },
      lualine_b = { { "branch", cond = function() return vim.o.columns >= 95 end } },
      lualine_c = { { "filename", path = 1 }, tag },
      lualine_x = { { "diagnostics", sections = { "error", "warn" } } },
      lualine_y = { { "filetype", icons_enabled = false, cond = function() return vim.o.columns >= 75 end } },
      lualine_z = { "location" },
    },
  },
}
