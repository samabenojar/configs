return function(c)
  local hl = {}
  for _, n in ipairs({ "", "Prompt", "Results", "Preview" }) do
    hl["Telescope" .. n .. "Normal"] = { fg = c.fg, bg = c.float }
    hl["Telescope" .. n .. "Border"] = { fg = c.border, bg = c.float }
  end
  for _, n in ipairs({ "", "Prompt", "Results", "Preview" }) do
    hl["Telescope" .. n .. "Title"] = { fg = c.green, bg = c.float, bold = true }
  end
  hl.TelescopeSelection = { bg = c.sel }
  hl.TelescopeSelectionCaret = { fg = c.green, bg = c.sel }
  hl.TelescopeMatching = { fg = c.green, bold = true }
  hl.TelescopeMultiSelection = { fg = c.purple }
  hl.TelescopePromptPrefix = { fg = c.green }
  hl.TelescopeResultsComment = { fg = c.muted }
  return hl
end
