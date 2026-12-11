return function(c)
  return {
    OilDir = { fg = c.blue }, OilDirIcon = { fg = c.blue },
    OilFile = { fg = c.fg },
    OilLink = { fg = c.green }, OilLinkTarget = { fg = c.muted },
    OilSocket = { fg = c.purple }, OilFifo = { fg = c.purple },
    OilCreate = { fg = c.green }, OilDelete = { fg = c.red },
    OilMove = { fg = c.yellow }, OilCopy = { fg = c.blue },
    OilChange = { fg = c.yellow }, OilRestore = { fg = c.green },
    OilPurge = { fg = c.red },
    OilTrash = { fg = c.muted }, OilTrashSourcePath = { fg = c.muted },
  }
end
