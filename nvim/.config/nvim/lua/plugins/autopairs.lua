return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  config = function()
    local npairs = require("nvim-autopairs")
    npairs.setup({
      check_ts = true,
      ts_config = {
        rust = {
          "string_literal",
          "raw_string_literal",
          "string_content",
          "char_literal",
          "line_comment",
          "block_comment",
        },
      },
    })
    -- In Lisps ' and ` quote a single form; they never come in pairs.
    for _, char in ipairs({ "'", "`" }) do
      for _, rule in ipairs(npairs.get_rules(char)) do
        rule.not_filetypes = vim.list_extend(vim.list_extend({}, rule.not_filetypes or {}), { "racket", "scheme", "lisp", "clojure" })
      end
    end
    -- setup() already attached the current buffer with the unfiltered rules.
    npairs.force_attach()
  end,
}
