return {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {
        -- blink.cmp already draws signature help; two popups would overlap
        lsp = { signature = { enabled = false } },
        presets = {
            command_palette = true, -- centred cmdline with the completion menu under it
            long_message_to_split = true, -- long output goes to a split, not a hit-enter prompt
            lsp_doc_border = true,
        },
    },
}
