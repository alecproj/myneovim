local function has_cyrillic(value)
  return type(value) == "string" and vim.fn.match(value, "[А-Яа-яЁё]") >= 0
end

return {
  "folke/which-key.nvim",
  event = "VeryLazy",

  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 300
  end,

  opts = {
    preset = "helix",

    delay = function(ctx)
      return ctx.plugin and 0 or 180
    end,

    triggers = {
      { "<leader>", mode = { "n", "v" } },
      { "g", mode = { "n", "v" } },
      { "[", mode = { "n", "v" } },
      { "]", mode = { "n", "v" } },
    },

    spec = {
      { "<leader>f", group = "Files / Search", icon = "󰱼" },
      { "<leader>b", group = "Buffers", icon = "󰓩" },
      { "<leader>a", group = "Project tags" },
      { "<leader>s", group = "Sessions" },
      { "<leader>g", group = "Git / Definition", icon = "󰊢" },
      { "<leader>l", group = "LSP / Diagnostics", icon = "󰒋" },
      { "<leader>d", group = "Debug", icon = "󰃤" },
      { "<leader>t", group = "Terminal / Tasks", icon = "" },

      { "<leader>c", group = "Comments" },
      { "<leader>m", group = "Markdown" },
      { "<leader>u", group = "Translation" },
      { "<leader>w", desc = "Save file", icon = "󰆓" },
      { "<leader>q", desc = "Quit window", icon = "󰗼" },
      { "<leader>h", desc = "Clear search highlight", icon = "󰎟" },
      { "<leader>/", desc = "Keymap cheatsheet", icon = "󰋖" },

      { "g", group = "Go to", icon = "󰁔" },
      { "[", group = "Previous", icon = "󰒮" },
      { "]", group = "Next", icon = "󰒭" },
    },

    icons = {
      breadcrumb = "»",
      separator = "➜",
      group = "+",
      mappings = true,
    },

    win = {
      border = "rounded",
      padding = { 1, 2 },
      wo = {
        winblend = 0,
      },
    },

    layout = {
      width = { min = 20, max = 50 },
      spacing = 4,
      align = "left",
    },

    sort = {
      "local",
      "order",
      "group",
      "alphanum",
      "mod",
    },

    filter = function(mapping)
      if not mapping.desc or mapping.desc == "" then
        return false
      end

      if has_cyrillic(mapping.lhs) or has_cyrillic(mapping.desc) or has_cyrillic(mapping.group) then
        return false
      end

      return true
    end,

    replace = {
      key = {
        { "<leader>", "SPC" },
        { "<space>", "SPC" },
        { "<cr>", "RET" },
        { "<tab>", "TAB" },
        { "<bs>", "BS" },
        { "<esc>", "ESC" },
      },
      desc = {
        { "<Plug>%(?(.*)%)?", "%1" },
        { "^%+", "" },
      },
    },
  },
}
