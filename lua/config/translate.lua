local M = {}
local active

function M.cancel()
  if active then
    active:kill(9)
    active = nil
  end
end

local function popup(result)
  local buf, win = vim.lsp.util.open_floating_preview(vim.split(result, "\n"), "text", {
    border = "rounded",
    max_width = 72,
    max_height = 10,
    focusable = true,
    title = " Translation · y copy · q close ",
  })
  vim.api.nvim_set_current_win(win)
  vim.keymap.set("n", "y", function()
    vim.fn.setreg('"', result)
    vim.api.nvim_win_close(win, true)
  end, { buffer = buf, desc = "Copy translation" })
  vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf, desc = "Close translation" })
end

local function online(text, source, target)
  if #text > 500 then
    return vim.notify("MyMemory: maximum 500 UTF-8 bytes", vim.log.levels.WARN)
  end
  vim.ui.select({ "Cancel", "Translate online" }, {
    prompt = "MyMemory GET (" .. source .. " → " .. target .. "): " .. text,
  }, function(_, choice)
    if choice == 2 then
      M.run(text, source, target, true)
    end
  end)
end

function M.run(text, source, target, network)
  M.cancel()
  text = vim.trim(text or "")
  if text == "" then
    return
  end
  if #text > 2048 then
    return vim.notify("Select a shorter phrase (2048 bytes max)")
  end

  local cmd, input
  local env = vim.env
  if network then
    if #text > 500 then
      return
    end
    cmd = {
      "curl",
      "-q",
      "-fsSG",
      "--data-urlencode",
      "q@-",
      "--data-urlencode",
      "langpair=" .. source .. "|" .. target,
      "https://api.mymemory.translated.net/get",
    }
    input = text
  elseif env.NVIM_TRANSLATE_CMD then
    cmd = { env.NVIM_TRANSLATE_CMD, source, target }
    input = text
  elseif env.NVIM_OLLAMA_MODEL then
    local url = env.NVIM_OLLAMA_URL or "http://127.0.0.1:11434"
    if not (url:match("^http://127%.0%.0%.1:%d+$") or url:match("^http://localhost:%d+$")) then
      return vim.notify("Use a loopback Ollama URL with port", vim.log.levels.WARN)
    end
    cmd = { "curl", "-q", "--noproxy", "*", "-fsS", "--json", "@-", url .. "/api/generate" }
    input = vim.json.encode({
      model = env.NVIM_OLLAMA_MODEL,
      stream = false,
      keep_alive = 0,
      system = ("Translate technical text from %s to %s. Return only the translation."):format(
        source,
        target
      ),
      prompt = text,
      options = { num_ctx = 2048, num_predict = 256 },
    })
  else
    vim.notify("Set NVIM_OLLAMA_MODEL or NVIM_TRANSLATE_CMD for local translation")
    return online(text, source, target)
  end

  local function failed(message)
    vim.notify(message, vim.log.levels.WARN)
    if not network then
      online(text, source, target)
    end
  end

  local job
  local ok
  ok, job = pcall(
    vim.system,
    cmd,
    {
      stdin = input,
      cwd = vim.uv.os_tmpdir(),
      text = true,
      timeout = vim.g.translate_timeout_ms or 15000,
    },
    vim.schedule_wrap(function(res)
      if active ~= job then
        return
      end
      active = nil
      if res.code == 124 then
        return failed("Translation timed out")
      end
      if res.code ~= 0 then
        return failed("Translation backend unavailable")
      end
      local result = res.stdout
      if cmd[1] == "curl" then
        local decoded, data = pcall(vim.json.decode, result)
        if not decoded or type(data) ~= "table" then
          return failed("Invalid translation response")
        end
        if network then
          result = tonumber(data.responseStatus) == 200
            and type(data.responseData) == "table"
            and data.responseData.translatedText
        else
          result = data.response
        end
      end
      if type(result) ~= "string" or vim.trim(result) == "" then
        return failed("No translation returned")
      end
      popup(vim.trim(result))
    end)
  )
  if not ok then
    return failed("Check translation executable and PATH")
  end
  active = job
end

function M.translate(source, target, prompt)
  if prompt then
    return vim.ui.input({ prompt = source .. " → " .. target .. ": " }, function(text)
      if text then
        M.run(text, source, target)
      end
    end)
  end
  local mode = vim.fn.mode()
  local text
  if mode == "n" then
    text = vim.fn.expand("<cword>")
  else
    text = table.concat(
      vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), {
        type = mode,
        exclusive = vim.o.selection == "exclusive",
      }),
      "\n"
    )
    vim.cmd.normal({ args = { vim.keycode("<Esc>") }, bang = true })
  end
  text = text:gsub("_+", " "):gsub("(%u)(%u%l)", "%1 %2"):gsub("([%l%d])(%u)", "%1 %2")
  M.run(text, source, target)
end

return M
