local count = 0
local config = { name = "lifestream", depth = 3 }
local function bump(items)
  if count > 0 then
    items:insert(config.label)
  end
  return count
end
local ok = pcall(error, "boom")
