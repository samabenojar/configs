return function(c)
  local hl = {
    CmpItemAbbr = { fg = c.fg },
    CmpItemAbbrDeprecated = { fg = c.dim, strikethrough = true },
    CmpItemAbbrMatch = { fg = c.green, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = c.green, bold = true },
    CmpItemMenu = { fg = c.muted },
    CmpGhostText = { fg = c.dim },
  }
  for kind, col in pairs(require("lifestream.kinds")) do
    hl["CmpItemKind" .. kind] = { fg = c[col] }
  end
  return hl
end
