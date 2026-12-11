vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true

vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.showbreak = "↪ "

vim.opt.completeopt = {
    "menu",
    "menuone",
    "noselect",
    "popup",
}

vim.opt.diffopt:append("algorithm:histogram")
vim.opt.diffopt:append("context:3")
vim.opt.diffopt:remove("inline:char")
vim.opt.diffopt:append("inline:word")

