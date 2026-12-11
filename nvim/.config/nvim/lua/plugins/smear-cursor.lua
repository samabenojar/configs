return {
  "sphamba/smear-cursor.nvim",
  event = "VeryLazy",
  opts = {
    cursor_color = "#50C878",
    -- nvim background is transparent; this is the colour the trail blends toward
    transparent_bg_fallback_color = "#111820",
    -- a little slower than default (0.6 / 0.45)
    stiffness = 0.55,
    trailing_stiffness = 0.38,
  },
}
