-- Nesting-depth colours for parentheses; needs the Tree-sitter parser for the filetype.
return {
    "HiPhish/rainbow-delimiters.nvim",
    ft = "racket",
    init = function()
        vim.g.rainbow_delimiters = { whitelist = { "racket" } }
    end,
}
