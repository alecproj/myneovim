return {
  "neovim/nvim-lspconfig",
  config = function()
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

    vim.lsp.config("pyright", {
      settings = {
        pyright = {
          disableOrganizeImports = true,
        },
        python = {
          analysis = {
            typeCheckingMode = "strict",
            autoSearchPaths = true,
            useLibraryCodeForTypes = true,
          },
        },
      },
    })

    vim.lsp.config("ruff", {})

    vim.lsp.config("ts_ls", {})

    vim.lsp.config("ltex", {})

    vim.lsp.config("clangd", {
      cmd = {
        "clangd",
        "--query-driver=/usr/bin/arm-none-eabi-*",
        "--background-index",
        "--log=verbose",
      },
    })

    vim.lsp.config("bashls", {})
    vim.lsp.config("csharp_ls", {})
    vim.lsp.config("qmlls", {})

    vim.lsp.enable({
      "lua_ls",
      "pyright",
      "ruff",
      "ts_ls",
      "ltex",
      "clangd",
      "bashls",
      "csharp_ls",
      "qmlls",
    })
  end,
}
