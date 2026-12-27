return {
  "folke/persistence.nvim",
  keys = {
    { "<leader>ss", function()
      local persistence = require("persistence")
      local file = persistence.current()
      if vim.fn.filereadable(file) == 1 and vim.fn.confirm("Replace session " .. file .. "?", "&Yes\n&Cancel", 2) ~= 1 then
        return
      end
      local cwd = vim.fn.getcwd()
      for _, buf in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
        if vim.bo[buf.bufnr].buftype == "" and buf.name ~= "" and not vim.fs.relpath(cwd, buf.name) then
          return vim.notify("Buffer outside session directory: " .. buf.name, vim.log.levels.WARN)
        end
      end
      local options = vim.o.sessionoptions
      vim.opt.sessionoptions = { "buffers", "curdir", "folds", "tabpages", "winsize" }
      local ok, err = pcall(persistence.save)
      vim.o.sessionoptions = options
      if not ok then
        return vim.notify(tostring(err), vim.log.levels.ERROR)
      end
      vim.notify("Saved " .. file)
    end, desc = "Save directory session" },
    { "<leader>sl", function()
      local persistence = require("persistence")
      if vim.fn.filereadable(persistence.current()) == 0 then
        return vim.notify("No session for this directory")
      end
      if #vim.fn.getbufinfo({ bufmodified = 1 }) > 0 then
        return vim.notify("Save edits before loading a session", vim.log.levels.WARN)
      end
      persistence.load()
    end, desc = "Load directory session" },
  },
  config = function()
    local persistence = require("persistence")
    persistence.setup({ branch = false })
    persistence.stop()
  end,
}
