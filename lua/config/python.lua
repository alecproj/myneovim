local M = {}

function M.interpreter(root)
  for _, dir in ipairs({ root .. "/.venv", root .. "/venv", vim.env.VIRTUAL_ENV, vim.env.CONDA_PREFIX }) do
    if vim.fn.executable(dir .. "/bin/python") == 1 then
      return dir .. "/bin/python"
    end
  end
  return vim.fn.exepath("python3")
end

local function project_python()
  return M.interpreter(vim.fs.root(0, { ".venv", "venv", ".git" }) or vim.fn.getcwd())
end

function M.setup()
  local dap = require("dap")
  local python = require("dap-python")
  python.resolve_python = project_python

  python.setup("debugpy-adapter", { include_configs = false })
  local resolve = dap.adapters.python

  -- Resolve the adapter on each launch, including launch.json entries.
  local function adapter(callback, config)
    resolve(function(spec)
      if spec.type == "executable" and vim.fn.executable(spec.command) == 0 then
        local interpreter = project_python()
        local path = interpreter ~= "" and vim.fs.dirname(interpreter) .. "/debugpy-adapter" or ""
        if vim.fn.executable(path) == 0 then
          return vim.notify("Install debugpy via Mason or the project venv", vim.log.levels.WARN)
        end
        spec.command = path
      end
      callback(spec)
    end, config)
  end
  dap.adapters.python = adapter
  dap.adapters.debugpy = adapter
end

function M.debug()
  require("dap").run({
    type = "python",
    request = "launch",
    name = "Current Python file",
    program = vim.api.nvim_buf_get_name(0),
    pythonPath = project_python(),
  })
end

return M
