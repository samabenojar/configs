-- Attach mode: Neovim runs the IDE server (lock file in ~/.claude/ide) and does
-- not spawn a terminal. Start `claude` in another pane (tmux) and run `/ide`,
-- or launch it with `claude --ide`, to connect.
return {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    lazy = false,

    opts = {
        terminal = {
            provider = "none",
        },
    },

    keys = {
        { "<leader>ca", "<cmd>ClaudeCodeAdd %<cr>", desc = "Claude: add current buffer" },
        { "<leader>cs", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Claude: send selection" },
        { "<leader>ci", "<cmd>ClaudeCodeStatus<cr>", desc = "Claude: connection status" },
        { "<leader>cy", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Claude: accept diff" },
        { "<leader>cn", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Claude: deny diff" },
    },
}
