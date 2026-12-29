local c = require("config.palette")

local function tag()
  local grapple = package.loaded.grapple
  if grapple and vim.bo.buftype == "" and vim.api.nvim_buf_get_name(0) ~= "" then
    local index = grapple.name_or_index({ buffer = 0 })
    return index and ("★ " .. index) or ""
  end
  return ""
end

local function terminal()
  return vim.bo.filetype == "toggleterm"
end

local function badge(color)
  return { fg = c.transperent, bg = color, gui = "bold" }
end

local theme = {
  normal = {
    a = badge(c.lavender),
    b = { fg = c.text, bg = c.raised },
    c = { fg = c.muted, bg = c.transperent },
    z = { fg = c.lavender, bg = c.raised, gui = "bold" },
  },
  insert = { a = badge(c.green) },
  visual = { a = badge(c.rose) },
  command = { a = badge(c.peach) },
  replace = { a = badge(c.error) },
  terminal = { a = badge(c.blue) },
}

return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      theme = theme,
      section_separators = { left = "", right = "" },
      component_separators = "",
      globalstatus = true,
    },
    sections = {
      lualine_a = {
        { "mode", fmt = function(mode)
          return vim.o.columns < 80 and mode:sub(1, 1) or mode
        end },
      },
      lualine_b = {
        { "branch", icon = "", cond = function() return not terminal() and vim.o.columns >= 95 end },
        { function() return " " .. (vim.b.toggle_number or "") end, cond = terminal },
      },
      lualine_c = {
        { "filename", path = 1, color = { fg = c.text }, cond = function() return not terminal() end },
        { tag, color = { fg = c.peach } },
        { function() return "F4 New   F6 → F7 ←   F8 Stop   F3 Hide" end, cond = terminal },
      },
      lualine_x = {
        { "diagnostics", sections = { "error", "warn" }, symbols = { error = " ", warn = " " } },
        { "filetype", icons_enabled = false, cond = function() return not terminal() and vim.o.columns >= 75 end },
      },
      lualine_y = {},
      lualine_z = { { "location", cond = function() return not terminal() end } },
    },
  },
}
