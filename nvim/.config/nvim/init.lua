vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.keymaps")

-- lazy.nvim resets runtimepath, which drops vscode-neovim's runtime dir
-- (module 'vscode.internal'). Inside VS Code, map keys to VS Code commands instead.
if vim.g.vscode then
    require("config.vscode")
else
    require("config.lazy")
    require("lifestream").setup({ transparent = true })
    vim.cmd.colorscheme("lifestream")
end
