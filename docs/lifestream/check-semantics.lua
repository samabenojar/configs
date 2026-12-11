local here = debug.getinfo(1, "S").source:sub(2)
local dir = vim.fn.fnamemodify(here, ":p:h")
vim.opt.rtp:prepend(dir .. "/../../nvim/.config/nvim")
require("lifestream").setup({ transparent = false })
vim.cmd.colorscheme("lifestream")
local resolve = require("lifestream.resolve")

local lua, py = dir .. "/samples/semantics.lua", dir .. "/samples/semantics.py"
-- { rule, file, anchor, token, nth, expected }
local cases = {
  { "ordinary identifier", lua, "local count", "count", 1, "neutral" },
  { "identifier use", lua, "return count", "count", 1, "neutral" },
  { "parameter", py, "def fetch", "url", 1, "neutral" },
  { "loop variable", py, "for attempt", "attempt", 1, "neutral" },
  { "string", lua, '"lifestream"', '"lifestream"', 1, "green" },
  { "string", py, '"failed"', '"failed"', 1, "green" },
  { "table key / property", lua, "name =", "name", 1, "green" },
  { "field access", lua, "config.label", "label", 1, "green" },
  { "attribute access", py, "self.session", "session", 1, "green" },
  { "function definition", lua, "local function bump", "bump", 1, "blue" },
  { "method call", lua, "items:insert", "insert", 1, "blue" },
  { "method call", py, ".get(", "get", 1, "blue" },
  { "builtin call", py, "range(", "range", 1, "blue" },
  { "control flow", lua, "if count", "if", 1, "purple" },
  { "return", lua, "return count", "return", 1, "purple" },
  { "loop keyword", py, "for attempt", "for", 1, "purple" },
  { "definition keyword", py, "def fetch", "def", 1, "purple" },
  { "number", lua, "depth = 3", "3", 1, "yellow" },
  { "constant", py, "MAX_RETRIES = 3", "MAX_RETRIES", 1, "yellow" },
  { "class name", py, "class Client", "Client", 1, "yellow" },
  { "builtin type", py, "url: str", "str", 1, "yellow" },
  { "None", py, "from None", "None", 1, "yellow" },
  { "exception keyword", py, "try:", "try", 1, "red" },
  { "exception keyword", py, "except", "except", 1, "red" },
  { "exception keyword", py, "raise", "raise", 1, "red" },
}

local fails, n = {}, 0
local bufs = {}
for _, case in ipairs(cases) do
  local rule, file, anchor, token, nth, expected = unpack(case)
  n = n + 1
  local got, group = "unresolved", "-"
  if not bufs[file] then
    local buf, _, err = resolve.open_scratch(file)
    bufs[file] = buf or err
  end
  local buf = bufs[file]
  if type(buf) == "number" then
    for row, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
      if line:find(anchor, 1, true) then
        local init, col = 1, nil
        for _ = 1, nth do
          col = line:find(token, init, true)
          init = col and col + 1
        end
        if col then
          local eff = resolve.at(buf, row - 1, col - 1)
          got, group = resolve.classify(eff), tostring(eff.group)
        end
        break
      end
    end
  end
  if got ~= expected then
    fails[#fails + 1] = ("FAIL %s %s %s %s %s %s"):format(rule, vim.fn.fnamemodify(file, ":t"), token, expected, got, group)
  end
end

local RED = 0xE58D99
local function check(label, ok)
  n = n + 1
  if not ok then
    fails[#fails + 1] = "FAIL " .. label
  end
end
check("DiagnosticError", resolve.group_fg("DiagnosticError") == RED and resolve.classify_ui("DiagnosticError") == "excluded")
check("GitSignsDelete", resolve.group_fg("GitSignsDelete") == RED and resolve.classify_ui("GitSignsDelete") == "excluded")
check("DiffDelete", resolve.classify_ui("DiffDelete") == "excluded")
for _, g in ipairs({ "@comment.error", "@diff.minus" }) do
  check(g, resolve.group_fg(g) == RED and resolve.classify({ group = g, fg = resolve.group_fg(g) }) == "annotation")
end

if #fails == 0 then
  print("PASS " .. n)
else
  print(table.concat(fails, "\n"))
  vim.cmd.cquit(1)
end
