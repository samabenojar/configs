return function(c)
  local hl = {
    BlinkCmpMenu = { fg = c.fg, bg = c.float },
    BlinkCmpMenuBorder = { fg = c.border, bg = c.float },
    BlinkCmpMenuSelection = { bg = c.sel },
    BlinkCmpScrollBarThumb = { bg = c.border },
    BlinkCmpScrollBarGutter = { bg = c.surface },
    BlinkCmpLabel = { fg = c.fg },
    BlinkCmpLabelDeprecated = { fg = c.dim, strikethrough = true },
    BlinkCmpLabelMatch = { fg = c.green, bold = true },
    BlinkCmpLabelDetail = { fg = c.muted },
    BlinkCmpLabelDescription = { fg = c.muted },
    BlinkCmpGhostText = { fg = c.dim },
    BlinkCmpDoc = { fg = c.fg, bg = c.float },
    BlinkCmpDocBorder = { fg = c.border, bg = c.float },
    BlinkCmpDocSeparator = { fg = c.border, bg = c.float },
    BlinkCmpSignatureHelp = { fg = c.fg, bg = c.float },
    BlinkCmpSignatureHelpBorder = { fg = c.border, bg = c.float },
    BlinkCmpSignatureHelpActiveParameter = { fg = c.yellow, bold = true },
    BlinkCmpSource = { fg = c.muted },
  }
  for kind, col in pairs(require("lifestream.kinds")) do
    hl["BlinkCmpKind" .. kind] = { fg = c[col] }
  end
  return hl
end
