return {
    "neovim/nvim-lspconfig",
    dependencies = { "saghen/blink.cmp", "b0o/SchemaStore.nvim" },

    config = function()
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(event)
                local client =
                    vim.lsp.get_client_by_id(event.data.client_id)

                if not client then
                    return
                end

                if client:supports_method("textDocument/codeAction") then
                    vim.keymap.set({ "n", "v" }, "<leader>la", vim.lsp.buf.code_action, {
                        buffer = event.buf,
                        desc = "LSP: code action",
                    })
                end


                if
                    vim.bo[event.buf].filetype == "markdown"
                    and client:supports_method("textDocument/definition")
                then
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
                        buffer = event.buf,
                        desc = "Markdown: go to definition",
                    })
                end
            end,
        })

        vim.lsp.config("*", {
            capabilities = require("blink.cmp").get_lsp_capabilities(),
        })

        vim.lsp.config("jsonls", {
            settings = {
                json = {
                    schemas = require("schemastore").json.schemas(),
                    validate = { enable = true },
                },
            },
        })

        vim.lsp.enable("jsonls")
        vim.lsp.enable("marksman")
        vim.lsp.enable("pyright")
        vim.lsp.enable("postgres_lsp")
        vim.lsp.config("rust_analyzer", {
            settings = {
                ["rust-analyzer"] = {
                    assist = {
                        expressionFillDefault = "default",
                    },
                },
            },
        })

        vim.lsp.enable("rust_analyzer")
        -- needs `raco pkg install racket-langserver`
        vim.lsp.enable("racket_langserver")
    end,
}
