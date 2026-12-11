local blend = require("lifestream.util").blend

return function(c)
  local colours = { c.green, c.green, c.blue, c.blue, c.fg_dim, c.fg_dim }
  local hl = {
    RenderMarkdownCode = { bg = c.surface },
    RenderMarkdownCodeInline = { fg = c.green, bg = c.surface },
    RenderMarkdownBullet = { fg = c.green },
    RenderMarkdownQuote = { fg = c.muted },
    RenderMarkdownLink = { fg = c.blue },
    RenderMarkdownTableHead = { fg = c.blue, bold = true },
    RenderMarkdownTableRow = { fg = c.border },
    RenderMarkdownChecked = { fg = c.green },
    RenderMarkdownUnchecked = { fg = c.muted },
    RenderMarkdownDash = { fg = c.border },
  }
  for i, col in ipairs(colours) do
    hl["RenderMarkdownH" .. i .. "Bg"] = { bg = blend(col, c.bg, 0.10) }
    hl["RenderMarkdownH" .. i] = { fg = col, bold = true }
  end
  return hl
end
