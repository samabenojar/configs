return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",

    config = function()
        vim.api.nvim_create_autocmd("FileType", {
            pattern = {
                "python",
                "sql",
                "yaml",
                "lua",
                "bash",
                "json",
                "racket",
            },

            callback = function()
                vim.treesitter.start()

                if vim.bo.filetype == "json" then
                    vim.wo[0][0].foldmethod = "expr"
                    vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
                    vim.wo[0][0].foldlevel = 99
                end
            end,
        })
    end,
}
