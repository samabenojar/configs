local dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h")
vim.opt.rtp:prepend(dir .. "/../../nvim/.config/nvim")
local palette = require("lifestream.palette")
local base = palette.base
local errs = {}
local function err(m) errs[#errs + 1] = m end

local function slurp(p) return table.concat(vim.fn.readfile(p), "\n") end
local theme = vim.json.decode(slurp(dir .. "/../../omp/.omp/agent/themes/lifestream.json"))

local varmap = {
  bg = "bg", surface = "surface", float = "float", sel = "sel", border = "border",
  borderMuted = "border_muted", dim = "dim", muted = "muted", fgDim = "fg_dim", fg = "fg",
  green = "green", blue = "blue", purple = "purple", yellow = "yellow", red = "red",
}
for k, v in pairs(theme.vars) do
  local key = varmap[k]
  if key then
    if v:lower() ~= base[key]:lower() then err(("var %s %s != palette %s"):format(k, v, base[key])) end
  elseif k ~= "okTint" and k ~= "errTint" then
    err("unmapped var " .. k)
  end
end
for k in pairs(varmap) do
  if not theme.vars[k] then err("missing var " .. k) end
end
for i, hex in ipairs(palette.ansi) do
  if (theme.terminal.ansi[i] or ""):lower() ~= hex:lower() then err("omp ansi " .. i) end
end
if #theme.terminal.ansi ~= 16 then err("omp ansi length") end

local required = vim.split(
  "accent border borderAccent borderMuted success error warning muted dim text thinkingText "
  .. "selectedBg userMessageBg customMessageBg toolPendingBg toolSuccessBg toolErrorBg statusLineBg "
  .. "userMessageText customMessageText customMessageLabel toolTitle toolOutput "
  .. "mdHeading mdLink mdLinkUrl mdCode mdCodeBlock mdCodeBlockBorder mdQuote mdQuoteBorder mdHr mdListBullet "
  .. "toolDiffAdded toolDiffRemoved toolDiffContext syntaxComment syntaxKeyword syntaxFunction syntaxVariable "
  .. "syntaxString syntaxNumber syntaxType syntaxOperator syntaxPunctuation "
  .. "thinkingOff thinkingMinimal thinkingLow thinkingMedium thinkingHigh thinkingXhigh bashMode pythonMode "
  .. "statusLineSep statusLineModel statusLinePath statusLineGitClean statusLineGitDirty statusLineContext "
  .. "statusLineSpend statusLineStaged statusLineDirty statusLineUntracked statusLineOutput statusLineCost statusLineSubagents",
  " ", { trimempty = true })
for _, t in ipairs(required) do
  if theme.colors[t] == nil then err("omp token missing: " .. t) end
end

for _, f in ipairs(vim.fn.glob(dir .. "/terminal/*", false, true)) do
  local text = slurp(f):lower()
  local name = vim.fn.fnamemodify(f, ":t")
  local wanted = vim.list_extend(vim.deepcopy(palette.ansi), { base.bg, base.fg, "#83D6A2", "#28434A" })
  for _, hex in ipairs(wanted) do
    if not text:find(hex:lower(), 1, true) then err(name .. " missing " .. hex) end
  end
end

if #errs == 0 then
  print("OK")
else
  print(table.concat(errs, "\n"))
  vim.cmd.cquit(1)
end
