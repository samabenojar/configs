-- VS Code keymaps: each plugin mapping from lua/plugins/ gets the closest VS Code command.
-- Not ported:
--   <leader>dt / <leader>do: VS Code has no window diff mode (nvim defaults from keymaps.lua remain).
--   Trouble <leader>xX, xq, xl and which-key <leader>?: no VS Code equivalent.
--   Insert <C-Space>, Markdown gd, Treesitter, render-markdown, image, poimandres, mason, omp,
--   after/ftplugin/markdown.lua: VS Code owns completion, definition, highlighting, rendering, theme.

local function action(cmd)
    return function()
        require("vscode").action(cmd)
    end
end

local function map(mode, lhs, cmd, desc)
    vim.keymap.set(mode, lhs, action(cmd), { desc = desc })
end

-- keymaps.lua (override): window navigation across editor groups
map("n", "<C-h>", "workbench.action.navigateLeft", "Focus left")
map("n", "<C-j>", "workbench.action.navigateDown", "Focus down")
map("n", "<C-k>", "workbench.action.navigateUp", "Focus up")
map("n", "<C-l>", "workbench.action.navigateRight", "Focus right")

-- keymaps.lua (override conform)
map("n", "<leader>cf", "editor.action.formatDocument", "Format")
map("x", "<leader>cf", "editor.action.formatSelection", "Format")

-- telescope
map("n", "<leader>ff", "workbench.action.quickOpen", "Find files")
map("n", "<leader>fb", "workbench.action.showAllEditors", "Find buffers")
map("n", "<leader>fg", "workbench.action.findInFiles", "Live grep")
map("n", "<leader>fh", "workbench.action.showCommands", "Help tags")
map("n", "<leader>fs", "workbench.view.scm", "Git status")
map("n", "<leader>ld", "editor.action.revealDefinition", "Definitions")
map("n", "<leader>lr", "editor.action.goToReferences", "References")
map("n", "<leader>li", "editor.action.goToImplementation", "Implementations")
map("n", "<leader>ls", "workbench.action.gotoSymbol", "Document symbols")
map("n", "<leader>lS", "workbench.action.showAllSymbols", "Workspace symbols")
map("n", "<leader>le", "workbench.actions.view.problems", "Diagnostics")

-- gitsigns
map("n", "]c", "workbench.action.editor.nextChange", "Next Git hunk")
map("n", "[c", "workbench.action.editor.previousChange", "Previous Git hunk")
map("n", "<leader>hp", "editor.action.dirtydiff.next", "Preview Git hunk")
map({ "n", "x" }, "<leader>hs", "git.stageSelectedRanges", "Stage Git hunk")
map({ "n", "x" }, "<leader>hr", "git.revertSelectedRanges", "Reset Git hunk")
map("n", "<leader>hd", "git.openChange", "Diff against index")
map("n", "<leader>hb", "gitlens.toggleLineBlame", "Blame line")

-- trouble
map("n", "<leader>xx", "workbench.actions.view.problems", "Diagnostics")

-- oil
map("n", "-", "workbench.files.action.showActiveFileInExplorer", "Open parent directory")

-- claudecode
map("n", "<leader>ca", "claude-vscode.insertAtMention", "Add current buffer to Claude")
map("x", "<leader>cs", "claude-vscode.insertAtMention", "Send selection to Claude")
map("n", "<leader>ci", "claude-vscode.focus", "Focus Claude")
map("n", "<leader>cy", "claude-vscode.acceptProposedDiff", "Accept Claude diff")
map("n", "<leader>cn", "claude-vscode.rejectProposedDiff", "Reject Claude diff")

-- native gf: the extension remaps it to go-to-declaration; open the file under the cursor instead
vim.keymap.set("n", "gf", function()
    require("vscode").action("workbench.action.quickOpen", { args = { vim.fn.expand("<cfile>") } })
end, { desc = "Open file under cursor" })
