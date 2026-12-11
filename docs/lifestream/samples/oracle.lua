local M = {}
local data = { alpha = 1, beta = true, gamma = nil, text = "a\tb" }

function M.add(self, x)
  self.items:insert(x)
  return #self.items
end

local function run(fn)
  local ok, err = pcall(error, "x")
  if not ok then
    return false, err
  end
  return fn(data.alpha, 2.5, 0x10)
end

-- a plain comment about the module
M.run = run
M.name = "oracle"
M.flag = false

return M
