return {
    "neovim/nvim-lspconfig",
    config = function()
        ---@type table<string, any>
        local lspconfig = require("lspconfig")

        lspconfig.lua_ls.setup({
            on_init = function(client)
                local path = client.workspace_folders[1].name
                if vim.loop.fs_stat(path .. "/.luarc.json") or vim.loop.fs_stat(path .. "/.luarc.jsonc") then
                    return
                end

                client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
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

        lspconfig.pyright.setup({
            settings = {
                pyright = {
                    disableOrganizeImports = true, -- imports будет править Ruff
                },
                python = {
                    analysis = {
                        typeCheckingMode = "strict", -- или "basic"
                        autoSearchPaths = true,
                        useLibraryCodeForTypes = true,
                    },
                },
            },
        })

        lspconfig.ruff.setup({})

        lspconfig.ts_ls.setup({})
        lspconfig.ltex.setup({})
        -- lspconfig.clangd.setup({})
        lspconfig.clangd.setup({
          cmd = {
            "clangd",
            "--query-driver=/usr/bin/arm-none-eabi-*",
            "--background-index",
            "--log=verbose",
          },
        })
        lspconfig.bashls.setup({})
        lspconfig.csharp_ls.setup({})
        lspconfig.qmlls.setup({})
    end,
}
