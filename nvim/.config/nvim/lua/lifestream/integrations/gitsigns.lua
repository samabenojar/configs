local blend = require("lifestream.util").blend

return function(c)
  return {
    GitSignsAdd = { fg = c.green }, GitSignsStagedAdd = { fg = c.green },
    GitSignsChange = { fg = c.yellow }, GitSignsStagedChange = { fg = c.yellow },
    GitSignsDelete = { fg = c.red }, GitSignsChangedelete = { fg = c.red },
    GitSignsTopdelete = { fg = c.red }, GitSignsStagedDelete = { fg = c.red },
    GitSignsStagedChangedelete = { fg = c.red }, GitSignsStagedTopdelete = { fg = c.red },
    GitSignsUntracked = { fg = c.blue },
    GitSignsAddInline = { bg = blend(c.green, c.bg, 0.25) },
    GitSignsDeleteInline = { bg = blend(c.red, c.bg, 0.25) },
    GitSignsChangeInline = { bg = blend(c.yellow, c.bg, 0.25) },
    GitSignsAddLn = { link = "DiffAdd" },
    GitSignsDeleteLn = { link = "DiffDelete" },
    GitSignsDeleteVirtLn = { link = "DiffDelete" },
    GitSignsChangeLn = { link = "DiffChange" },
    GitSignsCurrentLineBlame = { fg = c.dim },
    GitSignsAddPreview = { link = "DiffAdd" },
    GitSignsDeletePreview = { link = "DiffDelete" },
  }
end
