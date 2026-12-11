return function(c, opts)
  return {
    TroubleNormal = { fg = c.fg, bg = opts.transparent and "NONE" or c.surface },
    TroubleNormalNC = { link = "TroubleNormal" },
    TroubleText = { fg = c.fg_dim },
    TroubleCount = { fg = c.purple },
    TroubleDirectory = { fg = c.blue },
    TroubleFilename = { fg = c.fg },
    TroubleIconFile = { fg = c.blue },
    TroublePos = { fg = c.muted },
    TroubleIndent = { fg = c.border_muted },
    TroubleIndentFoldOpen = { fg = c.muted },
    TroubleIndentFoldClosed = { fg = c.muted },
    TroublePreview = { bg = c.sel },
  }
end
