vim.opt_local.conceallevel = 2
-- Soft-wrapped rows of a fenced block nested in a list or quote start left of the
-- first row (wrap indent cells are painted, the block's own indent is not), which
-- leaves a stair-stepped code background. Keep Markdown windows unwrapped.
vim.opt_local.wrap = false
vim.opt_local.linebreak = true

vim.opt_local.foldmethod = "expr"
vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt_local.foldlevel = 99
