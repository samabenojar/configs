local M = {}

M.defaults = {
  transparent = true,
  italics = { comments = true, keywords = false, parameters = false },
  comment_style = "normal", -- "normal" muted | "dim" palette.dim | "bright" #8AA3A4
  dim_inactive = true,
  contrast = "normal", -- "normal" | "high" | "low"
  terminal_colors = true,
  integrations = {
    telescope = true, snacks = true, blink = true, cmp = true, gitsigns = true,
    trouble = true, which_key = true, oil = true, render_markdown = true,
    lazy = true, mason = true,
  },
  on_colors = nil, -- function(c)
  on_highlights = nil, -- function(hl, c)
}

M.options = vim.deepcopy(M.defaults)

function M.setup(user)
  M.options = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), user or {})
  return M.options
end

return M
