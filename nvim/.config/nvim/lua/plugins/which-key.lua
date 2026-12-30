return {
    "folke/which-key.nvim",
    event = "VeryLazy",

    opts = {
        preset = "modern",

        icons = {
            mappings = false,
        },

        spec = {
            { "<leader>f", group = "Find" },
            { "<leader>l", group = "LSP" },
            { "<leader>h", group = "Git hunks" },
            { "<leader>c", group = "Code / Claude", mode = { "n", "v" } },
            { "<leader>o", group = "OMP" },
            { "<leader>m", group = "Markdown", mode = "n" },
            { "<leader>x", group = "Problems / Lists" },
            { "<leader>g", group = "Git" },
            { "<leader>d", group = "Diff (window)" },
            { "<leader>r", group = "Run" },
            { "<leader>e", group = "Eval (Conjure)", mode = { "n", "v" } },
            { "<leader>t", group = "Test" },
        },
    },

    keys = {
        {
            "<leader>g-",
            function()
                require("which-key").show({ keys = "<leader>", mode = "n" })
            end,
            desc = "Back to leader menu",
        },
        {
            "<leader>?",
            function()
                require("which-key").show({
                    global = false,
                })
            end,
            desc = "Buffer-local keymaps",
        },
    },
}
