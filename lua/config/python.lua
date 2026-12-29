local M = {}

function M.interpreter(root)
  for _, dir in ipairs({ root .. "/.venv", root .. "/venv", vim.env.VIRTUAL_ENV, vim.env.CONDA_PREFIX }) do
    if vim.fn.executable(dir .. "/bin/python") == 1 then
      return dir .. "/bin/python"
    end
  end
  return vim.fn.exepath("python3")
end

function M.debug()
  local path = vim.fn.exepath("debugpy-adapter")
  if path == "" then
    path = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python"
  end
  if vim.fn.executable(path) == 0 then
    path = M.interpreter(vim.fs.root(0, { ".venv", "venv", ".git" }) or vim.fn.getcwd())
    if path == "" or vim.system({ path, "-c", "import debugpy" }):wait(1500).code ~= 0 then
      return vim.notify("Install debugpy via Mason or the project venv", vim.log.levels.WARN)
    end
  end
  local python = require("dap-python")
  python.setup(path, { include_configs = false })
  python.resolve_python = function()
    return M.interpreter(vim.fs.root(0, { ".venv", "venv", ".git" }) or vim.fn.getcwd())
  end
  require("dap").run({
    type = "python",
    request = "launch",
    name = "Current Python file",
    program = vim.api.nvim_buf_get_name(0),
    pythonPath = python.resolve_python(),
  })
end

return M
