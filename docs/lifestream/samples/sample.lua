-- Small LRU cache module.
local M = {}

local Cache = {}
Cache.__index = Cache

function M.new(capacity)
  assert(type(capacity) == "number" and capacity > 0, "capacity must be positive")
  return setmetatable({ capacity = capacity, size = 0, order = {}, items = {} }, Cache)
end

local function touch(order, key)
  for i, k in ipairs(order) do
    if k == key then
      table.remove(order, i)
      break
    end
  end
  table.insert(order, key)
end

function Cache:get(key)
  local value = self.items[key]
  if value == nil then
    return nil
  end
  touch(self.order, key)
  return value
end

function Cache:set(key, value)
  if self.items[key] == nil then
    if self.size >= self.capacity then
      local oldest = table.remove(self.order, 1)
      self.items[oldest] = nil
      self.size = self.size - 1
    end
    self.size = self.size + 1
  end
  self.items[key] = value
  touch(self.order, key)
end

function Cache:load(path)
  local ok, err = pcall(function()
    for line in io.lines(path) do
      local k, v = line:match("^(%w+)=(.*)$")
      if k then
        self:set(k, v)
      end
    end
  end)
  if not ok then
    error("failed to load " .. path .. ": " .. tostring(err))
  end
  return self.size
end

return M
