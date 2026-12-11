return function(c)
  return {
    MasonNormal = { fg = c.fg, bg = c.float },
    MasonHeader = { fg = c.bg, bg = c.green, bold = true },
    MasonHeading = { fg = c.green, bold = true },
    MasonHighlight = { fg = c.green },
    MasonMuted = { fg = c.muted },
    MasonHighlightBlock = { fg = c.bg, bg = c.green },
    MasonHighlightBlockBold = { fg = c.bg, bg = c.green, bold = true },
    MasonError = { fg = c.red },
    MasonWarning = { fg = c.yellow },
  }
end
