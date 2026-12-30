-- vim-racket turns on Lisp indentation in its ftplugin, but Neovim's indent loader resets it afterwards.
vim.bo.lisp = true
vim.bo.autoindent = true
