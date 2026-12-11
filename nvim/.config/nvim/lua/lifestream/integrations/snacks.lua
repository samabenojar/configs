return function(c)
  local hl = {
    SnacksPickerMatch = { fg = c.green, bold = true },
    SnacksPickerDir = { fg = c.muted },
    SnacksPickerFile = { fg = c.fg },
    SnacksPickerSelected = { fg = c.purple },
    SnacksPickerPrompt = { fg = c.green },
    SnacksPickerTitle = { fg = c.green, bold = true },
    SnacksPickerPathHidden = { fg = c.dim },
    SnacksPickerPathIgnored = { fg = c.dim },
    SnacksPickerGitStatusAdded = { fg = c.green },
    SnacksPickerGitStatusStaged = { fg = c.green },
    SnacksPickerGitStatusModified = { fg = c.yellow },
    SnacksPickerGitStatusUntracked = { fg = c.blue },
    SnacksPickerGitStatusDeleted = { fg = c.red },
    SnacksIndent = { fg = c.border_muted },
    SnacksIndentScope = { fg = c.dim },
    SnacksDashboardHeader = { fg = c.green },
    SnacksDashboardKey = { fg = c.yellow },
    SnacksDashboardIcon = { fg = c.blue },
    SnacksDashboardDesc = { fg = c.fg },
    SnacksDashboardFooter = { fg = c.muted },
    SnacksDashboardTitle = { fg = c.blue },
    SnacksInputNormal = { fg = c.fg, bg = c.float },
    SnacksInputBorder = { fg = c.border, bg = c.float },
    SnacksInputTitle = { fg = c.green, bg = c.float, bold = true },
  }
  for _, n in ipairs({ "", "Input", "List", "Preview" }) do
    hl["SnacksPicker" .. n .. "Border"] = { fg = c.border, bg = c.float }
  end
  local levels = { Info = c.blue, Warn = c.yellow, Error = c.red, Debug = c.muted, Trace = c.muted }
  for level, col in pairs(levels) do
    hl["SnacksNotifier" .. level] = { fg = c.fg, bg = c.float }
    hl["SnacksNotifierBorder" .. level] = { fg = col, bg = c.float }
    hl["SnacksNotifierIcon" .. level] = { fg = col, bg = c.float }
    hl["SnacksNotifierTitle" .. level] = { fg = col, bg = c.float }
  end
  return hl
end
