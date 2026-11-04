vim.keymap.set("n", "<leader>w", "<cmd>write<CR>", {
    desc = "Save file",
})

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", {
    desc = "Clear search highlight",
})

vim.keymap.set("n", "<leader>v", function()
  local cmd = vim.fn.getreg("+")
  cmd = cmd:gsub("^:", "")
  vim.cmd(cmd)
end, {
  desc = "Execute clipboard command",
})

vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("i", "<S-Tab>", function()
    if vim.fn.pumvisible() == 1 then
        return "<C-p>"
    end

    if vim.snippet.active({ direction = -1 }) then
        return "<Cmd>lua vim.snippet.jump(-1)<CR>"
    end

    return "<C-d>"
end, {
    expr = true,
    desc = "Completion back, snippet back, otherwise dedent",
})

local function xclip_paste(selection)
    return function()
        local out = vim.fn.system({ "xclip", "-selection", selection, "-o" })
        out = out:gsub("\r", "")
        return { vim.split(out, "\n", { plain = true }), "" }
    end
end

-- WSLg hands Windows clipboard text over with CRLF; strip CR on paste.
vim.g.clipboard = {
    name = "xclip-strip-cr",
    copy = {
        ["+"] = { "xclip", "-selection", "clipboard", "-i" },
        ["*"] = { "xclip", "-selection", "primary", "-i" },
    },
    paste = {
        ["+"] = xclip_paste("clipboard"),
        ["*"] = xclip_paste("primary"),
    },
}

vim.opt.clipboard = "unnamedplus"

vim.keymap.set("n", "<leader>dt", "<cmd>diffthis<CR>", {
    desc = "Diff this window",
})

vim.keymap.set("n", "<leader>do", "<cmd>diffoff!<CR>", {
    desc = "Diff off",
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
    require("conform").format({
        async = false,
        lsp_format = "fallback",
    })
end, {
    desc = "Format code",
})

vim.keymap.set("n", "<leader>jq", function()
    local view = vim.fn.winsaveview()
    vim.cmd("%!jq .")
    if vim.v.shell_error ~= 0 then
        vim.cmd("silent undo")
        vim.notify("jq failed: invalid JSON", vim.log.levels.ERROR)
    end
    vim.fn.winrestview(view)
end, {
    desc = "Format buffer with jq",
})
