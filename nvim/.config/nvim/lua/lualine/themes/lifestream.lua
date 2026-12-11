local c = require("lifestream.palette").get()

local function mode(color)
  return {
    a = { fg = c.bg, bg = color, gui = "bold" },
    b = { fg = c.fg_dim, bg = c.sel },
    c = { fg = c.muted, bg = c.surface },
  }
end

return {
  normal = mode(c.blue),
  insert = mode(c.green),
  visual = mode(c.purple),
  replace = mode(c.yellow),
  command = mode(c.blue),
  inactive = {
    a = { fg = c.dim, bg = c.bg_dim },
    b = { fg = c.dim, bg = c.bg_dim },
    c = { fg = c.dim, bg = c.bg_dim },
  },
}
