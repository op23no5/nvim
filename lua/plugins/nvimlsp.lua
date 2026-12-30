
return {
    {
        "mason-org/mason.nvim",
        opts = {        ui = {
            icons = {
                package_installed = "✓",
                package_pending = "➜",
                package_uninstalled = "✗"
            },},},},
            {
                "neovim/nvim-lspconfig",
                config = function()
                vim.lsp.config("lua_ls", {
                    settings = {
                        Lua = {
                            runtime = { version = "LuaJIT"},
                            diagnostics = { globals = { "vim" } },
                            workspace = {
                            library = { vim.env.VIMRUNTIME },
                            checkThirdPart = false,
                            },
                        }
                    }
                })
                vim.lsp.config("rust_analyzer", {
                    settings = {
                        semanticHighlighting = {
--                          strings = { enable = false },
--                          rules = { enable = false }
                        }
                    }
                })
            end,

            },
            {
                "mason-org/mason-lspconfig.nvim",
                opts = {
                    ensure_installed = {
                        "lua_ls",
                        "rust_analyzer",
                    }},
                    dependencies = {
                        { "mason-org/mason.nvim", opts = {} },
                        "neovim/nvim-lspconfig",
                    },
                },
            }
