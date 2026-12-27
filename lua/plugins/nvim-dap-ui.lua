-- Project-specific debug configs are loaded from:
--   <project-root>/.vscode/launch.json
--
-- Do not add per-project dap.configurations.* entries here.
--
-- Example project file:
--   .vscode/launch.json
--
--   {
--     "version": "0.2.0",
--     "configurations": [
--       {
--         "name": "My STM32 Debug",
--         "type": "cortex-debug",
--         "request": "launch",
--
--         "servertype": "jlink",
--         "interface": "swd",
--         "device": "STM32F401CC",
--
--         "executable": "${workspaceFolder}/build/firmware.elf",
--         "cwd": "${workspaceFolder}",
--
--         "runToEntryPoint": "main",
--         "gdbPath": "arm-none-eabi-gdb",
--         "showDevDebugOutput": "raw"
--       }
--     ]
--   }
--
-- Usage:
--   1. Create .vscode/launch.json in the project root.
--   2. Put the project-specific executable, cwd, device and probe settings there.
--   3. Start nvim from the project root, or run:
--        :cd /path/to/project
--   4. Start debugging with nvim-dap as usual.

return {
  "rcarriga/nvim-dap-ui",
  keys = {
    {
      "<F5>",
      function()
        require("dap").continue()
      end,
      mode = "n",
      silent = true,
      desc = "DAP continue",
    },
    {
      "<F9>",
      function()
        require("dap").toggle_breakpoint()
      end,
      mode = "n",
      silent = true,
      desc = "DAP toggle breakpoint",
    },
    {
      "<F10>",
      function()
        require("dap").step_over()
      end,
      mode = "n",
      silent = true,
      desc = "DAP step over",
    },
    {
      "<F11>",
      function()
        require("dap").step_into()
      end,
      mode = "n",
      silent = true,
      desc = "DAP step into",
    },
    {
      "<F12>",
      function()
        require("dap").step_out()
      end,
      mode = "n",
      silent = true,
      desc = "DAP step out",
    },
    {
      "<leader>dt",
      function()
        require("dap").terminate()
      end,
      mode = "n",
      silent = true,
      desc = "DAP terminate",
    },
    { "<leader>dT", "<cmd>DapTerminateAll<CR>", mode = "n", silent = true, desc = "DAP terminate all" },
    {
      "<leader>dc",
      function()
        require("dap").continue()
      end,
      mode = "n",
      silent = true,
      desc = "DAP continue",
    },
    {
      "<leader>db",
      function()
        require("dap").toggle_breakpoint()
      end,
      mode = "n",
      silent = true,
      desc = "DAP toggle breakpoint",
    },
    {
      "<leader>do",
      function()
        require("dap").step_over()
      end,
      mode = "n",
      silent = true,
      desc = "DAP step over",
    },
    {
      "<leader>di",
      function()
        require("dap").step_into()
      end,
      mode = "n",
      silent = true,
      desc = "DAP step into",
    },
    {
      "<leader>dO",
      function()
        require("dap").step_out()
      end,
      mode = "n",
      silent = true,
      desc = "DAP step out",
    },
  },
  lazy = false,
  dependencies = {
    "jay-babu/mason-nvim-dap.nvim",
    "nvim-neotest/nvim-nio",
    "jedrzejboczar/nvim-dap-cortex-debug",
  },

  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    dap.adapters["esp-gdb"] = function(callback, config)
      local gdb = config.gdbPath
      if type(gdb) ~= "string" or vim.fn.executable(gdb) ~= 1 then
        vim.notify("ESP-IDF: check gdbPath: " .. tostring(gdb), vim.log.levels.ERROR)
        return
      end
      local elf = type(config.program) == "string" and config.program ~= "" and vim.fn.fnamemodify(config.program, ":p")

      if not elf or vim.fn.filereadable(elf) == 0 or (vim.uv.fs_stat(elf) or {}).type ~= "file" then
        vim.notify("ESP-IDF: ELF not found: " .. tostring(elf), vim.log.levels.ERROR)
        return
      end

      local file = io.open(elf, "rb")
      local magic = file and file:read(4)
      if file then
        file:close()
      end
      if magic ~= "\127ELF" then
        vim.notify("ESP-IDF: invalid ELF: " .. elf, vim.log.levels.ERROR)
        return
      end

      callback({
        type = "executable",
        command = gdb,
        args = {
          "--quiet",
          "--interpreter=dap",
          "--se",
          elf,
          "--eval-command",
          "set print pretty on",
        },
      })
    end

    -- Cortex Debug setup

    require("dap-cortex-debug").setup({
      debug = false,
      extension_path = nil,
      node_path = "node",
      dapui_rtt = true,
    })

    -- UI layout

    dapui.setup({
      layouts = {
        {
          elements = {
            { id = "scopes", size = 0.5 },
            { id = "breakpoints", size = 0.15 },
            { id = "stacks", size = 0.15 },
          },
          position = "left",
          size = 40,
        },
        {
          elements = {
            { id = "repl", size = 0.25 },
            { id = "console", size = 0.75 },
          },
          position = "bottom",
          size = 10,
        },
      },
    })

    -- Stable open / close logic

    dap.listeners.after.event_initialized["dapui_config"] = function()
      dapui.open()
    end

    dap.listeners.before.event_terminated["dapui_config"] = function()
      dapui.close()
    end

    dap.listeners.before.event_exited["dapui_config"] = function()
      dapui.close()
    end

    dap.listeners.before.disconnect["dapui_config"] = function()
      dapui.close()
    end

    dap.listeners.after.disconnect["dapui_config"] = function()
      dapui.close()
    end

    -- Force terminate command

    vim.api.nvim_create_user_command("DapTerminateAll", function()
      dap.terminate()
      dap.disconnect()
      dapui.close()
    end, {})
  end,
}
