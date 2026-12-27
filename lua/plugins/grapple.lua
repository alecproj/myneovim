local keys = {
  { "<leader>aa", "<cmd>Grapple toggle<CR>", desc = "Add or remove project tag" },
  { "<leader>al", "<cmd>Grapple toggle_tags<CR>", desc = "List project tags" },
}
for index = 1, 5 do
  table.insert(keys, {
    "<leader>" .. index,
    "<cmd>Grapple select index=" .. index .. "<CR>",
    desc = "Select project tag " .. index,
  })
end

return {
  "cbochs/grapple.nvim",
  cmd = "Grapple",
  event = "VeryLazy",
  keys = keys,
  opts = {
    scope = "git_branch",
    default_scopes = {
      git_branch = { cache = { event = { "DirChanged", "FocusGained" }, debounce = 0 } },
    },
  },
}
