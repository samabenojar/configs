return {
    "lewis6991/gitsigns.nvim",

    config = function()
        require("gitsigns").setup({
            attach_to_untracked = true,
            numhl = true,
            word_diff = true,
            current_line_blame = true,
            current_line_blame_opts = { delay = 500 },
            on_attach = function(bufnr)
                local gitsigns = require("gitsigns")

                local function map(mode, lhs, rhs, desc)
                    vim.keymap.set(mode, lhs, rhs, {
                        buffer = bufnr,
                        desc = desc,
                    })
                end

                -- Navigate Git hunks
                map("n", "]c", function()
                    if vim.wo.diff then
                        vim.cmd.normal({ "]c", bang = true })
                    else
                        gitsigns.nav_hunk("next")
                    end
                end, "Next Git change")

                map("n", "[c", function()
                    if vim.wo.diff then
                        vim.cmd.normal({ "[c", bang = true })
                    else
                        gitsigns.nav_hunk("prev")
                    end
                end, "Previous Git change")

                -- Preview
                map(
                    "n",
                    "<leader>hp",
                    gitsigns.preview_hunk,
                    "Preview Git hunk"
                )

                -- Stage
                map(
                    "n",
                    "<leader>hs",
                    gitsigns.stage_hunk,
                    "Stage Git hunk"
                )

                map("v", "<leader>hs", function()
                    gitsigns.stage_hunk({
                        vim.fn.line("."),
                        vim.fn.line("v"),
                    })
                end, "Stage selected Git lines")

                -- Reset
                map(
                    "n",
                    "<leader>hr",
                    gitsigns.reset_hunk,
                    "Reset Git hunk"
                )

                map("v", "<leader>hr", function()
                    gitsigns.reset_hunk({
                        vim.fn.line("."),
                        vim.fn.line("v"),
                    })
                end, "Reset selected Git lines")

                -- Diff
                map(
                    "n",
                    "<leader>hd",
                    gitsigns.diffthis,
                    "Diff file against Git index"
                )

                -- Blame
                map(
                    "n",
                    "<leader>hb",
                    gitsigns.blame_line,
                    "Blame current line"
                )
            end,
        })
    end,
}
