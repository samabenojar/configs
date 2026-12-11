return {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons",
    },
    ft = { "markdown" },

    keys = {
        {
            "<leader>mr",
            "<cmd>RenderMarkdown buf_toggle<CR>",
            ft = "markdown",
            desc = "Toggle Markdown rendering (buffer)",
        },
    },

    opts = {
        code = {
            style = "full",
            width = "full",
            left_margin = 0,
            left_pad = 0,
            background_inset = 0,
            border = "thick",
            highlight = "RenderMarkdownCode",
            highlight_border = "RenderMarkdownCodeBorder",
        },
    },

    config = function(_, opts)
        require("render-markdown").setup(opts)

        local markdown_ns = vim.api.nvim_create_namespace("markdown-omp-palette")
        vim.api.nvim_set_hl(markdown_ns, "Normal", {
            fg = "#A6C8FF",
        })

        local function set_markdown_text_color(event)
            local win = event and event.win or vim.api.nvim_get_current_win()
            if not vim.api.nvim_win_is_valid(win) then
                return
            end
            local buf = vim.api.nvim_win_get_buf(win)
            vim.api.nvim_win_set_hl_ns(
                win,
                vim.bo[buf].filetype == "markdown" and markdown_ns or 0
            )
        end

        vim.api.nvim_create_autocmd("BufWinEnter", {
            callback = set_markdown_text_color,
        })
        set_markdown_text_color()

        local function set_highlights()
            vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", {
                fg = "#00D7D7",
                bg = "NONE",
            })

            for i = 1, 6 do
                vim.api.nvim_set_hl(0, "RenderMarkdownH" .. i .. "Bg", {
                    bg = "#25283B",
                })
            end
        end

        set_highlights()
        vim.api.nvim_create_autocmd("ColorScheme", {
            callback = set_highlights,
        })
    end,
}
