-- rust-analyzer emits a plain `variable` token for `name` in "{name}"; colour it
-- like the braces (@lsp.type.formatSpecifier) so the whole placeholder matches.
local group = vim.api.nvim_create_augroup("rust_fmt_placeholder", { clear = false })
vim.api.nvim_clear_autocmds({ group = group, buffer = 0 })
vim.api.nvim_create_autocmd("LspTokenUpdate", {
  group = group,
  buffer = 0,
  callback = function(args)
    local token = args.data.token
    local buf, row, col = args.buf, token.line, token.start_col
    if token.type ~= "variable" or col == 0 then
      return
    end
    if vim.api.nvim_buf_get_text(buf, row, col - 1, row, col, {})[1] ~= "{" then
      return
    end
    local pos = vim.inspect_pos(buf, row, col - 1, { syntax = false, treesitter = false, extmarks = false, semantic_tokens = true })
    for _, e in ipairs(pos.semantic_tokens or {}) do
      if e.opts.hl_group == "@lsp.type.formatSpecifier.rust" then
        vim.lsp.semantic_tokens.highlight_token(token, buf, args.data.client_id, "@lsp.type.formatSpecifier")
        return
      end
    end
  end,
})
