return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  opts = {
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
  },
}
