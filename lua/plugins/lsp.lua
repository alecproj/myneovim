return {
  "neovim/nvim-lspconfig",
  dependencies = { "mason-org/mason.nvim", "hrsh7th/cmp-nvim-lsp" },
  config = function()
    local attach = require("config.lsp_keys")
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("UserLspConfig", {}),
      callback = function(ev)
        attach(ev.buf)
      end,
    })
    vim.lsp.config("*", { capabilities = require("cmp_nvim_lsp").default_capabilities() })

    vim.lsp.config("lua_ls", {
      on_init = function(client)
        local workspace_folders = client.workspace_folders
        local path = workspace_folders and workspace_folders[1] and workspace_folders[1].name

        if not path then
          return
        end

        if vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc") then
          return
        end

        client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua or {}, {
          runtime = {
            version = "LuaJIT",
          },
          workspace = {
            checkThirdParty = false,
            library = {
              vim.env.VIMRUNTIME,
            },
          },
        })
      end,
      settings = {
        Lua = {},
      },
    })

    vim.lsp.config("ruff", {
      handlers = {
        ["textDocument/diagnostic"] = function(err, params, ctx)
          if params and params.items and vim.lsp.is_enabled("pyright") then
            -- Ruff always reports parser errors, even with lint.ignore.
            params.items = vim.tbl_filter(function(d)
              return d.code ~= "invalid-syntax" and d.code ~= "F821"
            end, params.items)
          end
          vim.lsp.diagnostic.on_diagnostic(err, params, ctx)
        end,
      },
      on_attach = function(client)
        client.server_capabilities.hoverProvider = false
      end,
    })
    vim.lsp.config("pyright", {
      root_markers = { "pyrightconfig.json", "pyproject.toml", ".venv", "venv", "setup.py", "setup.cfg", "requirements.txt", "Pipfile", ".git" },
      before_init = function(_, config)
        local path = require("config.python").interpreter(config.root_dir or vim.fn.getcwd())
        if path ~= "" then
          config.settings.python.pythonPath = path
        end
      end,
      settings = {
        pyright = {
          disableOrganizeImports = true,
        },
        python = {
          analysis = {
            typeCheckingMode = "basic",
            diagnosticSeverityOverrides = {
              reportMissingImports = "error",
              reportUndefinedVariable = "error",
            },
            autoSearchPaths = true,
            useLibraryCodeForTypes = true,
          },
        },
      },
    })

    local clangd = {
      "clangd",
      "--query-driver=/usr/bin/arm-none-eabi-gcc,/usr/bin/arm-none-eabi-g++",
      "--background-index",
      "--log=error",
    }
    local database = vim.env.NVIM_CLANGD_BUILD
    if database and vim.fn.filereadable(database .. "/compile_commands.json") == 1 then
      table.insert(clangd, "--compile-commands-dir=" .. vim.fn.fnamemodify(database, ":p"))
    end
    vim.lsp.config("clangd", { cmd = clangd })

    -- Keep grammar checking for prose and project documentation.
    vim.lsp.config("ltex", {
      filetypes = { "gitcommit", "markdown", "org", "rst", "pandoc", "quarto", "rmd", "html", "xhtml", "mail", "text" },
    })

    -- These two upstream configs construct their commands dynamically.
    local commands = { ts_ls = "typescript-language-server", csharp_ls = "csharp-ls" }
    for _, name in ipairs({ "lua_ls", "pyright", "ruff", "ts_ls", "ltex", "clangd", "bashls", "csharp_ls", "qmlls", "dartls" }) do
      local config = vim.lsp.config[name]
      local cmd = commands[name] or (config and type(config.cmd) == "table" and config.cmd[1])
      if cmd and vim.fn.executable(cmd) == 1 then
        vim.lsp.enable(name)
      end
    end
  end,
}
