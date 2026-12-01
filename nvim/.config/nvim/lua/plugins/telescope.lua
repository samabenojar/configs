return {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
        "nvim-lua/plenary.nvim",
    },

    config = function()
        local telescope = require("telescope")
        local builtin = require("telescope.builtin")

        local open_with_trouble =
            require("trouble.sources.telescope").open

        telescope.setup({
            defaults = {
                path_display = { "filename_first" },
                layout_strategy = "vertical",
                layout_config = { vertical = { preview_height = 0.4, width = 0.95 } },
                mappings = {
                    i = {
                        ["<M-p>"] = require("telescope.actions.layout").toggle_preview,
                        ["<C-t>"] = open_with_trouble,
                    },

                    n = {
                        ["<C-t>"] = open_with_trouble,
                    },
                },
            },
        })

        vim.keymap.set("n", "<leader>ff", builtin.find_files, {
            desc = "Find files",
        })

        vim.keymap.set("n", "<leader>fb", builtin.buffers, {
            desc = "Find buffers",
        })

        vim.keymap.set("n", "<leader>fg", builtin.live_grep, {
            desc = "Find text",
        })

        vim.keymap.set("n", "<leader>/", builtin.current_buffer_fuzzy_find, {
            desc = "Fuzzy search current buffer",
        })

        vim.keymap.set("n", "<leader>fh", builtin.help_tags, {
            desc = "Find help",
        })

        vim.keymap.set("n", "<leader>fs", builtin.git_status, {
            desc = "Git status",
        })

        vim.keymap.set("n", "<leader>ld", builtin.lsp_definitions, {
            desc = "LSP definitions",
        })

        vim.keymap.set("n", "<leader>lr", builtin.lsp_references, {
            desc = "LSP references",
        })

        vim.keymap.set("n", "<leader>li", builtin.lsp_implementations, {
            desc = "LSP implementations",
        })

        vim.keymap.set("n", "<leader>ls", builtin.lsp_document_symbols, {
            desc = "LSP document symbols",
        })

        vim.keymap.set("n", "<leader>lS", builtin.lsp_dynamic_workspace_symbols, {
            desc = "LSP workspace symbols",
        })

        vim.keymap.set("n", "<leader>le", builtin.diagnostics, {
            desc = "LSP diagnostics",
        })
    end,
}
