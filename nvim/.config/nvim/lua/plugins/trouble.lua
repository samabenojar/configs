return {
	"folke/trouble.nvim",
	cmd = "Trouble",

	opts = {
		focus = true,
		auto_preview = true,
		auto_close = false,
	},

	keys = {
		{
			"<leader>xx",
			"<cmd>Trouble diagnostics toggle<CR>",
			desc = "Project diagnostics",
		},

		{
			"<leader>xX",
			"<cmd>Trouble diagnostics toggle filter.buf=0<CR>",
			desc = "Buffer diagnostics",
		},

		{
			"<leader>xq",
			"<cmd>Trouble qflist toggle<CR>",
			desc = "Quickfix list",
		},

		{
			"<leader>xl",
			"<cmd>Trouble loclist toggle<CR>",
			desc = "Location list",
		},
	},
}
