local output_path = vim.fn.stdpath("config") .. "/KEYMAPS.md"

local modes = {
  n = "Normal",
  v = "Visual",
  x = "Visual",
  i = "Insert",
  t = "Terminal",
  o = "Operator",
}

local leader_groups = {
  { prefix = "<leader>f", name = "Files / Search" },
  { prefix = "<leader>b", name = "Buffers" },
  { prefix = "<leader>g", name = "Git" },
  { prefix = "<leader>l", name = "LSP / Diagnostics" },
  { prefix = "<leader>d", name = "Debug / DAP" },
  { prefix = "<leader>t", name = "Terminal / Tasks" },
  { prefix = "<leader>x", name = "LaTeX / VimTeX" },
  { prefix = "<leader>a", name = "AI / opencode" },
}

local non_leader_groups = {
  {
    name = "Core",
    keys = {
      ["jj"] = true,
      ["<C-c>"] = true,
    },
  },
  {
    name = "LSP / Diagnostics",
    keys = {
      ["gd"] = true,
      ["gr"] = true,
      ["gD"] = true,
      ["gi"] = true,
      ["K"] = true,
      ["<C-k>"] = true,
      ["[d"] = true,
      ["]d"] = true,
    },
  },
  {
    name = "Debug / DAP",
    prefixes = {
      "<F",
    },
  },
  {
    name = "Leap",
    keys = {
      ["s"] = true,
      ["S"] = true,
      ["gs"] = true,
    },
  },
  {
    name = "Window / Terminal",
    keys = {
      ["<C-H>"] = true,
      ["<C-L>"] = true,
    },
  },
  {
    name = "Buffers",
    keys = {
      ["<Tab>"] = true,
      ["<S-Tab>"] = true,
    },
  },
}

local leader_group_order = {
  "Core",
  "Files / Search",
  "Buffers",
  "Git",
  "LSP / Diagnostics",
  "Debug / DAP",
  "Terminal / Tasks",
  "LaTeX / VimTeX",
  "AI / opencode",
  "Clipboard",
}

local non_leader_group_order = {
  "Core",
  "Buffers",
  "LSP / Diagnostics",
  "Debug / DAP",
  "Leap",
  "Window / Terminal",
}

local supplemental_entries = {
  -- Buffer-local LSP mappings are created only after LspAttach,
  -- so headless generation usually cannot see them.
  {
    section = "Non-leader keymaps",
    group = "LSP / Diagnostics",
    mode = "n",
    mode_name = "Normal",
    lhs = "gD",
    desc = "Go to declaration",
  },
  {
    section = "Non-leader keymaps",
    group = "LSP / Diagnostics",
    mode = "n",
    mode_name = "Normal",
    lhs = "gi",
    desc = "Go to implementation",
  },
  {
    section = "Non-leader keymaps",
    group = "LSP / Diagnostics",
    mode = "n",
    mode_name = "Normal",
    lhs = "K",
    desc = "Hover documentation",
  },
  {
    section = "Non-leader keymaps",
    group = "LSP / Diagnostics",
    mode = "n",
    mode_name = "Normal",
    lhs = "<C-k>",
    desc = "Signature help",
  },
  {
    section = "Leader keymaps",
    group = "LSP / Diagnostics",
    mode = "n",
    mode_name = "Normal",
    lhs = "<leader>ln",
    desc = "Rename symbol",
  },
  {
    section = "Leader keymaps",
    group = "LSP / Diagnostics",
    mode = "n/v",
    mode_name = "Normal / Visual",
    lhs = "<leader>la",
    desc = "Code action",
  },
  {
    section = "Leader keymaps",
    group = "LSP / Diagnostics",
    mode = "n",
    mode_name = "Normal",
    lhs = "<leader>lf",
    desc = "Format buffer",
  },
}

local function has_cyrillic(value)
  return type(value) == "string" and value:find("[А-Яа-яЁё]") ~= nil
end

local function markdown_escape(value)
  return tostring(value)
    :gsub("\\", "\\\\")
    :gsub("|", "\\|")
end

local function normalize_lhs(lhs)
  lhs = lhs
    :gsub("<Space>", "<leader>")
    :gsub("<space>", "<leader>")
    :gsub("<Leader>", "<leader>")

  -- Neovim API may expose <leader>x as a literal leading space: " x".
  if lhs:sub(1, 1) == " " then
    lhs = "<leader>" .. lhs:sub(2)
  end

  return lhs
end

local function starts_with(value, prefix)
  return value:sub(1, #prefix) == prefix
end

local function get_leader_group(lhs, desc)
  if desc and desc:lower():find("clipboard") then
    return "Clipboard"
  end

  if lhs == "<leader>w" or lhs == "<leader>q" or lhs == "<leader>wq" or lhs == "<leader>h" or lhs == "<leader>?" then
    return "Core"
  end

  for _, item in ipairs(leader_groups) do
    if starts_with(lhs, item.prefix) then
      return item.name
    end
  end

  return nil
end

local function get_non_leader_group(lhs)
  for _, group in ipairs(non_leader_groups) do
    if group.keys and group.keys[lhs] then
      return group.name
    end

    if group.prefixes then
      for _, prefix in ipairs(group.prefixes) do
        if starts_with(lhs, prefix) then
          return group.name
        end
      end
    end
  end

  return nil
end

local function should_drop(mapping, lhs, desc)
  if not desc or desc == "" then
    return true
  end

  if has_cyrillic(lhs) or has_cyrillic(desc) then
    return true
  end

  if lhs:find("<Plug>") then
    return true
  end

  if desc:find("LM %(translate") then
    return true
  end

  if desc:find("^:help") then
    return true
  end

  -- Built-in Neovim 0.12 LSP defaults. They are useful, but not part of our custom scheme.
  if desc:find("^vim%.lsp%.") then
    return true
  end

  -- Default/comment/textobject mappings from plugins; not part of this keymap refactor.
  if desc == "Toggle comment"
    or desc == "Toggle comment line"
    or desc == "Comment textobject"
    or desc:find("Select .*node")
    or desc:find("vim%.snippet%.jump")
  then
    return true
  end

  return false
end

local function classify_entry(lhs, desc)
  if starts_with(lhs, "<leader>") then
    local group = get_leader_group(lhs, desc)
    if group then
      return "Leader keymaps", group
    end

    return nil, nil
  end

  local group = get_non_leader_group(lhs)
  if group then
    return "Non-leader keymaps", group
  end

  return nil, nil
end

local function make_seen_key(entry)
  return table.concat({
    entry.section,
    entry.group,
    entry.mode,
    entry.lhs,
    entry.desc,
  }, "|")
end

local function collect_keymaps()
  local entries = {}
  local seen = {}

  for mode, mode_name in pairs(modes) do
    for _, mapping in ipairs(vim.api.nvim_get_keymap(mode)) do
      local lhs = normalize_lhs(mapping.lhs)
      local desc = mapping.desc

      if not should_drop(mapping, lhs, desc) then
        local section, group = classify_entry(lhs, desc)

        if section and group then
          local entry = {
            section = section,
            group = group,
            mode = mode,
            mode_name = mode_name,
            lhs = lhs,
            desc = desc,
          }

          local key = make_seen_key(entry)
          if not seen[key] then
            seen[key] = true
            table.insert(entries, entry)
          end
        end
      end
    end
  end

  for _, entry in ipairs(supplemental_entries) do
    local key = make_seen_key(entry)
    if not seen[key] then
      seen[key] = true
      table.insert(entries, entry)
    end
  end

  table.sort(entries, function(a, b)
    if a.section ~= b.section then
      return a.section < b.section
    end

    if a.group ~= b.group then
      return a.group < b.group
    end

    if a.mode ~= b.mode then
      return a.mode < b.mode
    end

    return a.lhs < b.lhs
  end)

  return entries
end

local function group_rank(group, order)
  for index, name in ipairs(order) do
    if name == group then
      return index
    end
  end

  return #order + 1
end

local function sorted_groups(section_entries, order)
  local groups = {}

  for group in pairs(section_entries) do
    table.insert(groups, group)
  end

  table.sort(groups, function(a, b)
    local rank_a = group_rank(a, order)
    local rank_b = group_rank(b, order)

    if rank_a ~= rank_b then
      return rank_a < rank_b
    end

    return a < b
  end)

  return groups
end

local function append_group(lines, group, entries)
  table.insert(lines, "### " .. group)
  table.insert(lines, "")
  table.insert(lines, "| Mode | Key | Action |")
  table.insert(lines, "|---|---|---|")

  for _, entry in ipairs(entries) do
    table.insert(
      lines,
      string.format(
        "| %s | `%s` | %s |",
        markdown_escape(entry.mode_name),
        markdown_escape(entry.lhs),
        markdown_escape(entry.desc)
      )
    )
  end

  table.insert(lines, "")
end

local function append_section(lines, title, entries, order)
  local by_group = {}

  for _, entry in ipairs(entries) do
    by_group[entry.group] = by_group[entry.group] or {}
    table.insert(by_group[entry.group], entry)
  end

  table.insert(lines, "## " .. title)
  table.insert(lines, "")

  for _, group in ipairs(sorted_groups(by_group, order)) do
    table.sort(by_group[group], function(a, b)
      if a.mode ~= b.mode then
        return a.mode < b.mode
      end

      return a.lhs < b.lhs
    end)

    append_group(lines, group, by_group[group])
  end
end

local function build_markdown(entries)
  local leader_entries = {}
  local non_leader_entries = {}

  for _, entry in ipairs(entries) do
    if entry.section == "Leader keymaps" then
      table.insert(leader_entries, entry)
    elseif entry.section == "Non-leader keymaps" then
      table.insert(non_leader_entries, entry)
    end
  end

  local lines = {
    "# Neovim Keymaps",
    "",
    "> Auto-generated from custom Neovim keymaps.",
    "> Do not edit manually. Run `make keymaps` to regenerate.",
    "",
  }

  append_section(lines, "Leader keymaps", leader_entries, leader_group_order)
  append_section(lines, "Non-leader keymaps", non_leader_entries, non_leader_group_order)

  return lines
end

local entries = collect_keymaps()
local lines = build_markdown(entries)

vim.fn.writefile(lines, output_path)

print(string.format("Generated KEYMAPS.md with %d custom keymaps", #entries))
