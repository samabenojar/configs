local blend = require("lifestream.util").blend

local M = {}

---@param c table palette
---@param opts table config.options
function M.get(c, opts)
  local t = opts.transparent
  local it = opts.italics
  local NONE = "NONE"
  local win_bg = t and NONE or c.bg
  local nc_bg = t and NONE or c.bg_dim
  local comment_fg = ({ normal = c.muted, dim = c.dim, bright = "#8AA3A4" })[opts.comment_style] or c.muted

  local hl = {}
  local function set(names, def)
    for name in names:gmatch("%S+") do
      hl[name] = def
    end
  end

  -- UI ---------------------------------------------------------------------
  hl.Normal = { fg = c.fg, bg = win_bg }
  hl.NormalNC = opts.dim_inactive and { fg = c.fg_dim, bg = nc_bg } or { link = "Normal" }
  hl.NormalFloat = { fg = c.fg, bg = c.float }
  hl.FloatBorder = { fg = c.border, bg = c.float }
  hl.FloatTitle = { fg = c.green, bg = c.float }
  hl.FloatFooter = { fg = c.muted, bg = c.float }
  set("CursorLine ColorColumn CursorColumn", { bg = c.surface })
  hl.CursorLineNr = { fg = c.green, bg = NONE, bold = true }
  hl.LineNr = { fg = c.dim, bg = NONE }
  set("SignColumn FoldColumn", { bg = NONE })
  hl.Folded = { fg = c.muted, bg = c.surface }
  set("Visual VisualNOS", { bg = c.sel })
  hl.Search = { fg = c.fg, bg = blend(c.blue, c.bg, 0.30) }
  set("IncSearch CurSearch", { fg = c.bg, bg = c.yellow })
  hl.MatchParen = { fg = c.green, bold = true }
  set("WinSeparator VertSplit", { fg = c.border })
  hl.Pmenu = { fg = c.fg, bg = c.float }
  hl.PmenuSel = { bg = c.sel }
  hl.PmenuSbar = { bg = c.surface }
  hl.PmenuThumb = { bg = c.border }
  hl.PmenuKind = { fg = c.fg_dim }
  hl.PmenuExtra = { fg = c.muted }
  hl.PmenuMatch = { fg = c.green, bold = true }
  hl.PmenuMatchSel = { fg = c.green, bg = c.sel, bold = true }
  hl.PmenuBorder = { fg = c.border, bg = c.bg_dim }
  hl.PmenuShadow = { bg = c.bg_dim }
  hl.StatusLine = { fg = c.fg_dim, bg = c.surface }
  hl.StatusLineNC = { fg = c.dim, bg = nc_bg }
  hl.StatusLineTerm = { link = "StatusLine" }
  hl.StatusLineTermNC = { link = "StatusLineNC" }
  hl.WinBar = { fg = c.fg_dim, bg = NONE }
  hl.WinBarNC = { fg = c.dim, bg = NONE }
  hl.TabLine = { fg = c.muted, bg = c.surface }
  hl.TabLineSel = { fg = c.fg, bg = c.sel }
  hl.TabLineFill = { bg = c.surface }
  hl.Title = { fg = c.green, bold = true }
  hl.Directory = { fg = c.blue }
  set("NonText Whitespace SpecialKey", { fg = c.border_muted })
  hl.EndOfBuffer = { fg = c.border_muted, bg = NONE }
  hl.Conceal = { fg = c.dim }
  set("Question MoreMsg", { fg = c.green })
  hl.ModeMsg = { fg = c.fg_dim }
  hl.WarningMsg = { fg = c.yellow }
  hl.ErrorMsg = { fg = c.red }
  hl.WildMenu = { link = "PmenuSel" }
  hl.QuickFixLine = { bg = c.sel }
  hl.SpellBad = { sp = c.red, undercurl = true }
  hl.SpellCap = { sp = c.yellow, undercurl = true }
  hl.SpellLocal = { sp = c.blue, undercurl = true }
  hl.SpellRare = { sp = c.purple, undercurl = true }
  set("Cursor TermCursor", { reverse = true })
  hl.lCursor = { link = "Cursor" }
  hl.Substitute = { fg = c.bg, bg = c.yellow }
  hl.Underlined = { fg = c.blue, underline = true }
  hl.Ignore = { fg = c.dim }
  hl.Todo = { fg = c.bg, bg = c.yellow, bold = true }
  hl.Added = { fg = c.green }
  hl.Changed = { fg = c.yellow }
  hl.Removed = { fg = c.red }

  -- Legacy syntax ----------------------------------------------------------
  hl.Comment = { fg = comment_fg, italic = it.comments or nil }
  set("Constant Number Float Boolean", { fg = c.yellow })
  set("String Character", { fg = c.green })
  set("Identifier Variable", { fg = c.fg })
  hl.Function = { fg = c.blue }
  set("Statement Conditional Repeat Label Keyword", { fg = c.purple, italic = it.keywords or nil })
  hl.Exception = { fg = c.red }
  hl.Operator = { fg = c.fg_dim }
  set("PreProc Include Define Macro PreCondit", { fg = c.purple })
  set("Type StorageClass Structure Typedef", { fg = c.yellow })
  set("Special Delimiter", { fg = c.fg_dim })
  hl.SpecialChar = { fg = c.green }
  hl.Tag = { fg = c.yellow }
  hl.Debug = { fg = c.purple }
  hl.Error = { fg = c.red }

  -- Tree-sitter ------------------------------------------------------------
  set("@variable @variable.builtin @module @module.builtin", { fg = c.fg })
  hl["@variable.parameter"] = { fg = c.fg, italic = it.parameters or nil }
  hl["@variable.member"] = { fg = c.green }
  set("@constant @constant.builtin @constant.macro", { fg = c.yellow })
  hl["@label"] = { fg = c.purple }
  set("@string @string.regexp @string.special @string.special.symbol @string.special.url @string.special.path @character @character.special", { fg = c.green })
  hl["@string.escape"] = { fg = c.green, bold = true }
  hl["@string.documentation"] = { fg = c.muted, italic = it.comments or nil }
  set("@boolean @number @number.float", { fg = c.yellow })
  set("@type @type.builtin @type.definition", { fg = c.yellow })
  set("@attribute @attribute.builtin @property", { fg = c.green })
  set("@function @function.builtin @function.call @function.macro @function.method @function.method.call", { fg = c.blue })
  hl["@constructor"] = { fg = c.yellow }
  hl["@operator"] = { fg = c.fg_dim }
  set(
    "@keyword @keyword.function @keyword.type @keyword.modifier @keyword.repeat @keyword.return @keyword.import "
      .. "@keyword.conditional @keyword.conditional.ternary @keyword.operator @keyword.directive "
      .. "@keyword.directive.define @keyword.coroutine @keyword.storage @keyword.debug",
    { fg = c.purple, italic = it.keywords or nil }
  )
  hl["@keyword.exception"] = { fg = c.red }
  set("@punctuation @punctuation.delimiter @punctuation.bracket @punctuation.special", { fg = c.fg_dim })
  hl["@comment"] = { link = "Comment" }
  hl["@comment.error"] = { fg = c.red, bold = true }
  hl["@comment.warning"] = { fg = c.yellow, bold = true }
  hl["@comment.todo"] = { fg = c.bg, bg = c.yellow, bold = true }
  hl["@comment.note"] = { fg = c.blue, bold = true }
  hl["@markup.strong"] = { fg = c.fg, bold = true }
  hl["@markup.italic"] = { italic = true }
  hl["@markup.strikethrough"] = { strikethrough = true }
  hl["@markup.underline"] = { underline = true }
  hl["@markup.heading"] = { fg = c.green, bold = true }
  local heading = { c.green, c.green, c.blue, c.blue, c.fg_dim, c.fg_dim }
  for i, col in ipairs(heading) do
    hl["@markup.heading." .. i] = { fg = col, bold = true }
  end
  hl["@markup.quote"] = { fg = c.muted }
  hl["@markup.math"] = { fg = c.yellow }
  set("@markup.link @markup.link.label", { fg = c.blue })
  hl["@markup.link.url"] = { fg = c.muted, underline = true }
  set("@markup.raw @markup.raw.block", { fg = c.green })
  hl["@markup.list"] = { fg = c.fg_dim }
  hl["@markup.list.checked"] = { fg = c.green }
  hl["@markup.list.unchecked"] = { fg = c.muted }
  hl["@diff.plus"] = { fg = c.green }
  hl["@diff.minus"] = { fg = c.red }
  hl["@diff.delta"] = { fg = c.yellow }
  set("@tag @tag.builtin", { fg = c.yellow })
  hl["@tag.attribute"] = { fg = c.green }
  hl["@tag.delimiter"] = { fg = c.fg_dim }

  -- LSP semantic tokens (priority 125 beats Tree-sitter; stay in agreement) -
  local lsp_links = {
    class = "@type", enum = "@type", interface = "@type", struct = "@type", type = "@type",
    typeParameter = "@type", namespace = "@module", ["function"] = "@function",
    method = "@function.method", macro = "@function.macro", decorator = "@attribute",
    enumMember = "@constant", property = "@property", parameter = "@variable.parameter",
    keyword = "@keyword", string = "@string", number = "@number", operator = "@operator",
    boolean = "@boolean", comment = "@comment", regexp = "@string.regexp",
  }
  for k, target in pairs(lsp_links) do
    hl["@lsp.type." .. k] = { link = target }
  end
  hl["@lsp.type.variable"] = {}
  hl["@lsp.type.formatSpecifier"] = { fg = c.yellow }
  hl["@lsp.typemod.variable.readonly"] = { link = "@constant" }
  hl["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" }
  hl["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" }
  hl["@lsp.typemod.method.defaultLibrary"] = { link = "@function.builtin" }
  hl["@lsp.typemod.type.defaultLibrary"] = { link = "@type.builtin" }
  hl["@lsp.mod.deprecated"] = { strikethrough = true }
  set("LspReferenceText LspReferenceRead LspReferenceWrite", { bg = c.sel })
  hl.LspSignatureActiveParameter = { fg = c.yellow, bold = true }
  hl.LspCodeLens = { fg = c.dim }
  hl.LspInlayHint = { fg = c.dim, bg = c.surface }
  hl.LspInfoBorder = { fg = c.border }

  -- Diagnostics ------------------------------------------------------------
  local diag = { Error = c.red, Warn = c.yellow, Info = c.blue, Hint = c.green, Ok = c.green }
  for kind, col in pairs(diag) do
    hl["Diagnostic" .. kind] = { fg = col }
    hl["DiagnosticUnderline" .. kind] = { sp = col, undercurl = true }
    hl["DiagnosticVirtualText" .. kind] = { fg = col, bg = blend(col, c.bg, 0.10) }
    hl["DiagnosticFloating" .. kind] = { fg = col, bg = c.float }
    hl["DiagnosticSign" .. kind] = { fg = col }
  end
  hl.DiagnosticDeprecated = { sp = c.muted, strikethrough = true }
  hl.DiagnosticUnnecessary = { fg = c.dim }

  -- Diff / git -------------------------------------------------------------
  hl.DiffAdd = { bg = blend(c.green, c.bg, 0.12) }
  hl.DiffChange = { bg = blend(c.yellow, c.bg, 0.10) }
  hl.DiffDelete = { fg = blend(c.red, c.bg, 0.55), bg = blend(c.red, c.bg, 0.12) }
  hl.DiffText = { bg = blend(c.yellow, c.bg, 0.24) }
  hl.diffAdded = { fg = c.green }
  hl.diffChanged = { fg = c.yellow }
  hl.diffRemoved = { fg = c.red }
  hl.diffFile = { fg = c.blue }
  hl.diffIndexLine = { fg = c.muted }
  hl.diffLine = { fg = c.purple }

  -- vim.health -------------------------------------------------------------
  hl.healthSuccess = { fg = c.green }
  hl.healthWarning = { fg = c.yellow }
  hl.healthError = { fg = c.red }

  return hl
end

return M
