local dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h")
vim.opt.rtp:prepend(dir .. "/../../nvim/.config/nvim")
require("lifestream").setup({ transparent = false })
vim.cmd.colorscheme("lifestream")

local files, json = {}, false
local args = _G.arg
for _, a in ipairs(args) do
  if a == "--json" then
    json = true
  else
    files[#files + 1] = a
  end
end

local analysis = require("lifestream.analysis")
local report = analysis.run({ paths = files, weight = "both" })
if json then
  local c = report.total.chr
  print(vim.json.encode({ green = c.green, blue = c.blue, purple = c.purple, yellow = c.yellow, red = c.red }))
else
  print(table.concat(analysis.format(report), "\n"))
end
