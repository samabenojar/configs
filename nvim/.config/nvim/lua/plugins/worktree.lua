return {
    "polarmutex/git-worktree.nvim",
    version = "^2",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope.nvim",
    },

    keys = {
        {
            "<leader>gw",
            function()
                require("telescope").extensions.git_worktree.git_worktree()
            end,
            desc = "Switch / delete worktree",
        },
        {
            "<leader>gc",
            function()
                require("telescope").extensions.git_worktree.create_git_worktree()
            end,
            desc = "Create worktree",
        },
    },

    config = function()
        local hooks = require("git-worktree.hooks")

        hooks.register(hooks.type.SWITCH, function(path, prev_path)
            vim.notify("Worktree: " .. prev_path .. " -> " .. path)
            hooks.builtins.update_current_buffer_on_switch(path, prev_path)
        end)

        require("telescope").load_extension("git_worktree")
    end,
}
