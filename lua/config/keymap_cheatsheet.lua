local M = {}

local state = {
  win = nil,
  buf = nil,
}

local section_order = {
  "Leader keymaps",
  "Non-leader keymaps",
}

local group_icons = {
  ["Core"] = "󰌌",
  ["Files / Search"] = "󰱼",
  ["Buffers"] = "󰓩",
  ["Git"] = "󰊢",
  ["LSP / Diagnostics"] = "󰒋",
  ["Debug / DAP"] = "󰃤",
  ["Terminal / Tasks"] = "",
  ["Clipboard"] = "󰅍",
  ["Leap"] = "󰿅",
  ["Window / Terminal"] = "󰖲",
}

local palette = require("config.palette")
local colors = {
  fg = palette.text,
  muted = palette.muted,
  border = palette.edge,
  title = palette.lavender,
  section = palette.rose,
  group = palette.blue,
  key = palette.green,
  mode = palette.peach,
}

local function config_root()
  return vim.fn.stdpath("config")
end

local function keymaps_path()
  return config_root() .. "/KEYMAPS.md"
end

local function read_lines(path)
  if vim.fn.filereadable(path) == 0 then
    return nil
  end

  return vim.fn.readfile(path)
end

local function strip(value)
  return (value or ""):gsub("^%s+", ""):gsub("%s+$", "")
end

local function unescape_markdown(value)
  return (value or ""):gsub("\\|", "|"):gsub("\\\\", "\\")
end

local function display_width(value)
  return vim.fn.strdisplaywidth(value or "")
end

local function truncate(value, max_width)
  value = value or ""

  if display_width(value) <= max_width then
    return value
  end

  local result = ""
  local width = 0

  for _, char in ipairs(vim.fn.split(value, [[\zs]])) do
    local char_width = display_width(char)

    if width + char_width > max_width - 1 then
      break
    end

    result = result .. char
    width = width + char_width
  end

  return result .. "…"
end

local function pad_right(value, width)
  value = truncate(value or "", width)

  local padding = width - display_width(value)
  if padding > 0 then
    return value .. string.rep(" ", padding)
  end

  return value
end

local function center(value, width)
  value = truncate(value or "", width)

  local padding = width - display_width(value)
  local left = math.floor(padding / 2)
  local right = padding - left

  return string.rep(" ", left) .. value .. string.rep(" ", right)
end

local function normalize_key(value)
  value = value or ""

  value = value:gsub("<Leader>", "<leader>"):gsub("<C%-([A-Z])>", function(key)
    return "<C-" .. key:lower() .. ">"
  end)

  if value:sub(1, 8) == "<leader>" then
    local suffix = value:sub(9)
    local parts = { "<leader>" }

    for _, char in ipairs(vim.fn.split(suffix, [[\zs]])) do
      table.insert(parts, char)
    end

    return table.concat(parts, " ")
  end

  return value
end

local function parse_keymaps(lines)
  local data = {}
  local current_section = nil
  local current_group = nil

  for _, raw_line in ipairs(lines) do
    local section = raw_line:match("^##%s+(.+)$")
    local group = raw_line:match("^###%s+(.+)$")

    if section then
      current_section = strip(section)
      data[current_section] = data[current_section] or {}
      current_group = nil
    elseif group and current_section then
      current_group = {
        name = strip(group),
        items = {},
      }

      table.insert(data[current_section], current_group)
    elseif current_section and current_group then
      local mode, key, action = raw_line:match("^|%s*(.-)%s*|%s*`(.-)`%s*|%s*(.-)%s*|%s*$")

      if mode and key and action then
        mode = strip(mode)
        key = strip(key)
        action = strip(action)

        if mode ~= "Mode" and not mode:match("^%-+$") then
          table.insert(current_group.items, {
            mode = unescape_markdown(mode),
            key = unescape_markdown(key),
            action = unescape_markdown(action),
          })
        end
      end
    end
  end

  return data
end

local function mode_badge(mode)
  local badges = { Visual = "[x]", Select = "[s]", Terminal = "[t]", Insert = "[i]", Operator = "[o]" }
  return badges[mode] or ""
end

local function rendered_line(text, highlights)
  return {
    text = text,
    highlights = highlights or {},
  }
end

local function plain(rendered_lines)
  local result = {}

  for _, item in ipairs(rendered_lines) do
    table.insert(result, item.text)
  end

  return result
end

local function add_span(highlights, group, start_col, end_col)
  if start_col and end_col and start_col < end_col then
    table.insert(highlights, {
      group = group,
      start_col = start_col,
      end_col = end_col,
    })
  end
end

local function shift_highlights(highlights, offset)
  local shifted = {}

  for _, hl in ipairs(highlights or {}) do
    table.insert(shifted, {
      group = hl.group,
      start_col = hl.start_col + offset,
      end_col = hl.end_col + offset,
    })
  end

  return shifted
end

local function make_group_block(group, width)
  local lines = {}
  local icon = group_icons[group.name] or "•"
  local title = icon .. "  " .. group.name
  local title_line = pad_right(title, width)
  local key_width = math.min(15, math.floor(width / 2))

  table.insert(
    lines,
    rendered_line(title_line, {
      {
        group = "KeymapCheatsheetGroup",
        start_col = 0,
        end_col = #title,
      },
    })
  )

  local rule_display_width = math.min(display_width(title) + 6, width)
  local rule = string.rep("─", rule_display_width)
  local rule_line = pad_right(rule, width)

  table.insert(
    lines,
    rendered_line(rule_line, {
      {
        group = "KeymapCheatsheetRule",
        start_col = 0,
        end_col = #rule,
      },
    })
  )

  for _, item in ipairs(group.items) do
    local key = normalize_key(item.key)
    local badge = mode_badge(item.mode)

    local prefix = "  "
    local key_text = pad_right(key, key_width)

    local action_width = width - display_width(prefix) - key_width - 1
    if badge ~= "" then
      action_width = action_width - display_width(badge) - 1
    end

    local action = truncate(item.action, math.max(action_width, 1))
    local text

    if badge ~= "" then
      text = pad_right(prefix .. key_text .. " " .. action .. " " .. badge, width)
    else
      text = pad_right(prefix .. key_text .. " " .. action, width)
    end

    local highlights = {}

    local key_start = #prefix
    local key_end = key_start + #vim.trim(key_text)
    add_span(highlights, "KeymapCheatsheetKey", key_start, key_end)

    local action_start = #prefix + #key_text + 1
    local action_end = action_start + #action
    add_span(highlights, "KeymapCheatsheetAction", action_start, action_end)

    if badge ~= "" then
      local badge_start = text:find(vim.pesc(badge))
      if badge_start then
        local badge_start_col = badge_start - 1
        add_span(highlights, "KeymapCheatsheetMode", badge_start_col, badge_start_col + #badge)
      end
    end

    table.insert(lines, rendered_line(text, highlights))
  end

  return lines
end

local function append_two_columns(output, left_block, right_block, column_width, gap)
  local max_lines = math.max(#left_block, #right_block)

  for index = 1, max_lines do
    local left = left_block[index] or rendered_line("")
    local right = right_block[index] or rendered_line("")

    local left_text = pad_right(left.text, column_width)
    local gap_text = string.rep(" ", gap)
    local right_text = pad_right(right.text, column_width)
    local text = left_text .. gap_text .. right_text

    local highlights = {}

    vim.list_extend(highlights, left.highlights or {})

    -- Extmark columns are byte offsets, not display columns.
    local right_offset = #left_text + #gap_text
    vim.list_extend(highlights, shift_highlights(right.highlights or {}, right_offset))

    table.insert(output, rendered_line(text, highlights))
  end
end

local function render_section(title, groups, total_width)
  local lines = {}
  local gap = 6
  local columns = total_width >= 102 and 2 or 1
  local column_width = columns == 2 and math.floor((total_width - gap) / 2) or total_width

  table.insert(lines, rendered_line(""))

  table.insert(
    lines,
    rendered_line(title, {
      {
        group = "KeymapCheatsheetSection",
        start_col = 0,
        end_col = #title,
      },
    })
  )

  local rule_display_width = math.min(display_width(title) + 10, total_width)
  local rule = string.rep("═", rule_display_width)

  table.insert(
    lines,
    rendered_line(rule, {
      {
        group = "KeymapCheatsheetRule",
        start_col = 0,
        end_col = #rule,
      },
    })
  )

  table.insert(lines, rendered_line(""))

  local index = 1

  while index <= #groups do
    local left = make_group_block(groups[index], column_width)
    if columns == 1 then
      vim.list_extend(lines, left)
    else
      local right = {}
      if groups[index + 1] then
        right = make_group_block(groups[index + 1], column_width)
      end

      append_two_columns(lines, left, right, column_width, gap)
    end
    table.insert(lines, rendered_line(""))

    index = index + columns
  end

  return lines
end

local function build_lines(data, total_width)
  local lines = {}

  local source_text = "Generated from KEYMAPS.md"
  local hint_text = "Scroll: j/k, arrows, C-d/C-u    Close: q, Esc, <leader> /"

  local source = center(source_text, total_width)
  local hint = center(hint_text, total_width)

  local source_start = source:find(vim.pesc(source_text)) or 1
  local hint_start = hint:find(vim.pesc(hint_text)) or 1

  table.insert(
    lines,
    rendered_line(source, {
      {
        group = "KeymapCheatsheetMuted",
        start_col = source_start - 1,
        end_col = source_start - 1 + #source_text,
      },
    })
  )

  table.insert(
    lines,
    rendered_line(hint, {
      {
        group = "KeymapCheatsheetMuted",
        start_col = hint_start - 1,
        end_col = hint_start - 1 + #hint_text,
      },
    })
  )

  table.insert(lines, rendered_line(""))

  for _, section in ipairs(section_order) do
    local groups = data[section]

    if groups and #groups > 0 then
      vim.list_extend(lines, render_section(section, groups, total_width))
    end
  end

  return lines
end

local function close()
  if state.win and vim.api.nvim_win_is_valid(state.win) then
    vim.api.nvim_win_close(state.win, true)
  end

  state.win = nil
  state.buf = nil
end

local function set_highlights()
  vim.api.nvim_set_hl(0, "KeymapCheatsheetTitle", {
    fg = colors.title,
    bold = true,
  })

  vim.api.nvim_set_hl(0, "KeymapCheatsheetMuted", {
    fg = colors.muted,
    italic = true,
  })

  vim.api.nvim_set_hl(0, "KeymapCheatsheetSection", {
    fg = colors.section,
    bold = true,
  })

  vim.api.nvim_set_hl(0, "KeymapCheatsheetGroup", {
    fg = colors.group,
    bold = true,
  })

  vim.api.nvim_set_hl(0, "KeymapCheatsheetKey", {
    fg = colors.key,
    bold = true,
  })

  vim.api.nvim_set_hl(0, "KeymapCheatsheetAction", {
    fg = colors.fg,
  })

  vim.api.nvim_set_hl(0, "KeymapCheatsheetMode", {
    fg = colors.mode,
    italic = true,
  })

  vim.api.nvim_set_hl(0, "KeymapCheatsheetRule", {
    fg = colors.border,
  })

  vim.api.nvim_set_hl(0, "KeymapCheatsheetBorder", {
    fg = colors.border,
  })
end

local function add_hl(buf, ns, group, row, col_start, col_end)
  local text = vim.api.nvim_buf_get_lines(buf, row, row + 1, false)[1] or ""

  col_start = math.max(col_start or 0, 0)
  col_end = col_end or #text

  if col_end == -1 then
    col_end = #text
  end

  col_end = math.min(col_end, #text)

  if col_start >= col_end then
    return
  end

  vim.api.nvim_buf_set_extmark(buf, ns, row, col_start, {
    end_col = col_end,
    hl_group = group,
    priority = 100,
  })
end

local function apply_highlights(buf, rendered_lines)
  set_highlights()

  local ns = vim.api.nvim_create_namespace("keymap_cheatsheet")
  vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)

  for row, item in ipairs(rendered_lines) do
    for _, hl in ipairs(item.highlights or {}) do
      add_hl(buf, ns, hl.group, row - 1, hl.start_col, hl.end_col)
    end
  end
end

function M.open()
  if state.win and vim.api.nvim_win_is_valid(state.win) then
    close()
    return
  end

  local path = keymaps_path()
  local file_lines = read_lines(path)

  if not file_lines then
    vim.notify("KEYMAPS.md not found. Run: make keymaps", vim.log.levels.ERROR)
    return
  end

  local width = math.min(math.floor(vim.o.columns * 0.9), 120)
  local height = math.min(math.floor(vim.o.lines * 0.84), 36)
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  local data = parse_keymaps(file_lines)
  local rendered_lines = build_lines(data, width - 6)
  local lines = plain(rendered_lines)

  local buf = vim.api.nvim_create_buf(false, true)

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].swapfile = false
  vim.bo[buf].modifiable = false
  vim.bo[buf].filetype = "keymap-cheatsheet"

  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
    title = " Keymaps ",
    title_pos = "center",
  })

  state.win = win
  state.buf = buf

  vim.wo[win].wrap = false
  vim.wo[win].cursorline = false
  vim.wo[win].number = false
  vim.wo[win].relativenumber = false
  vim.wo[win].signcolumn = "no"
  vim.wo[win].foldcolumn = "0"
  vim.wo[win].list = false
  vim.wo[win].winhighlight = table.concat({
    "FloatBorder:KeymapCheatsheetBorder",
    "NormalFloat:NormalFloat",
  }, ",")

  apply_highlights(buf, rendered_lines)

  local map_opts = { buffer = buf, silent = true, nowait = true }

  vim.keymap.set("n", "q", close, vim.tbl_extend("force", map_opts, { desc = "Close cheatsheet" }))
  vim.keymap.set("n", "<Esc>", close, vim.tbl_extend("force", map_opts, { desc = "Close cheatsheet" }))
  vim.keymap.set("n", "<leader>/", close, vim.tbl_extend("force", map_opts, { desc = "Close cheatsheet" }))

  vim.keymap.set("n", "j", "j", map_opts)
  vim.keymap.set("n", "k", "k", map_opts)
  vim.keymap.set("n", "<Down>", "j", map_opts)
  vim.keymap.set("n", "<Up>", "k", map_opts)
  vim.keymap.set("n", "<C-d>", "<C-d>", map_opts)
  vim.keymap.set("n", "<C-u>", "<C-u>", map_opts)
end

function M.setup()
  vim.api.nvim_create_user_command("Keymaps", function()
    M.open()
  end, {
    desc = "Open visual keymap cheatsheet",
  })
end

return M
