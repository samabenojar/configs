return function(c)
  return {
    LazyNormal = { fg = c.fg, bg = c.float },
    LazyButton = { bg = c.surface },
    LazyButtonActive = { bg = c.sel },
    LazyH1 = { fg = c.bg, bg = c.green, bold = true },
    LazyH2 = { fg = c.green, bold = true },
    LazyProgressDone = { fg = c.green },
    LazyProgressTodo = { fg = c.border },
    LazySpecial = { fg = c.blue },
    LazyReasonPlugin = { fg = c.yellow },
    LazyCommit = { fg = c.muted },
  }
end
