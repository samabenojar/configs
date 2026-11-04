-- Neovim's built-in popup menu (opened by <C-n>/<C-p> when blink's menu is hidden) is not blink's menu,
-- so blink's accept commands ignore it. Accept it here; returns nil when it is not showing.
local function accept_builtin_popup()
	if vim.fn.pumvisible() ~= 1 then
		return
	end
	local selected = vim.fn.complete_info({ "selected" }).selected
	return vim.api.nvim_replace_termcodes(selected == -1 and "<C-n><C-y>" or "<C-y>", true, false, true)
end

return {
	"saghen/blink.cmp",
	version = "1.*",
	event = "InsertEnter",

	opts = {
		keymap = {
			preset = "default",
			["<Tab>"] = {
				accept_builtin_popup,
				"select_and_accept",
				"snippet_forward",
				function()
					local line = vim.api.nvim_get_current_line()
					local col = vim.api.nvim_win_get_cursor(0)[2]
					-- only indent (literal Tab) when nothing but whitespace precedes the cursor
					if line:sub(1, col):match("^%s*$") then
						return false
					end
					local rest = line:sub(col + 1)
					local keys
					local next_char = rest:sub(1, 1)
					local steps_over = next_char:match("[%)%]%}>]") ~= nil
					if next_char:match("[\"'`]") then
						-- a quote is a closer only when an odd number of the same quote precede the cursor
						steps_over = select(2, line:sub(1, col):gsub(next_char, "")) % 2 == 1
					end
					if steps_over then
						-- directly before a closer: step over it
						keys = "<Right>"
					else
						local word = vim.fn.matchstr(rest, [[^\k\+]])
						if word ~= "" then
							-- on a word: jump to its end
							keys = string.rep("<Right>", vim.fn.strchars(word))
						else
							-- jump just past the next bracket closer, or to the end of the line when there is none
							-- (quotes are excluded here: the next quote may be an opener)
							local closer = rest:find("[%)%]%}>]")
							keys = closer and string.rep("<Right>", vim.fn.strchars(rest:sub(1, closer))) or "<End>"
						end
					end
					-- blink runs this inside an expr mapping (textlock), so return keys instead of moving the cursor
					return vim.api.nvim_replace_termcodes(keys, true, false, true)
				end,
				"fallback",
			},
			["<S-Tab>"] = {
				"snippet_backward",
				function()
					local col = vim.api.nvim_win_get_cursor(0)[2]
					-- only dedent when nothing but whitespace precedes the cursor
					if vim.api.nvim_get_current_line():sub(1, col):match("^%s*$") then
						return false
					end
					return vim.api.nvim_replace_termcodes("<Left>", true, false, true)
				end,
				"fallback",
			},
			["<CR>"] = { accept_builtin_popup, "select_and_accept", "fallback" },
		},
		completion = {
			documentation = { auto_show = true },
			ghost_text = { enabled = true },
		},
		sources = {
			default = { "lsp", "path", "snippets", "buffer" },
		},
		signature = { enabled = true },
	},
}
