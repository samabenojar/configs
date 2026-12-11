local util = require("lifestream.util")

local M = {}

local base = {
  bg = "#111820",
  bg_dim = "#0E141A",
  surface = "#162129",
  float = "#1B2830",
  sel = "#28434A",
  border = "#30454D",
  border_muted = "#25373E",
  dim = "#5B7578",
  muted = "#718A8C",
  fg_dim = "#A9BDBD",
  fg = "#D9E6E5",
  green = "#83D6A2",
  blue = "#82B9EB",
  purple = "#C5A0EA",
  yellow = "#E8CA82",
  red = "#E58D99",
  green_br = "#9DE3B6",
  blue_br = "#9CCBF2",
  purple_br = "#D6BAF2",
  yellow_br = "#F2DA9E",
  red_br = "#F0A8B1",
  cyan = "#7FD1CE",
  cyan_br = "#9FE0DE",
  white_br = "#EEF6F5",
}

local contrast = {
  normal = {},
  high = { muted = "#8AA3A4", dim = "#6E888B", border = "#3F5A63", sel = "#315460", fg_dim = "#BCCFCE" },
  low = { muted = "#64797B", dim = "#4D6467", border = "#2A3D44", sel = "#223A40", fg_dim = "#98ACAC" },
}

--- ANSI 0..15 in terminal order.
M.ansi = {
  "#1B2830", "#E58D99", "#83D6A2", "#E8CA82", "#82B9EB", "#C5A0EA", "#7FD1CE", "#D9E6E5",
  "#5B7578", "#F0A8B1", "#9DE3B6", "#F2DA9E", "#9CCBF2", "#D6BAF2", "#9FE0DE", "#EEF6F5",
}

M.base = base
M.blend = util.blend

---@param opts? { contrast?: string, on_colors?: fun(c: table) }
function M.get(opts)
  opts = opts or {}
  local c = vim.tbl_extend("force", base, contrast[opts.contrast or "normal"] or {})
  if opts.on_colors then
    opts.on_colors(c)
  end
  return c
end

return M
