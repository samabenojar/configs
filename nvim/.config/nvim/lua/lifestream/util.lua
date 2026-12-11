local M = {}

---@param hex string "#rrggbb"
local function rgb(hex)
  local n = tonumber(hex:sub(2), 16)
  return math.floor(n / 65536) % 256, math.floor(n / 256) % 256, n % 256
end

--- Linear mix of `fg` over `bg`; alpha 1 = all fg.
---@return string "#rrggbb"
function M.blend(fg, bg, alpha)
  local fr, fgc, fb = rgb(fg)
  local br, bgc, bb = rgb(bg)
  local function mix(f, b)
    return math.floor(alpha * f + (1 - alpha) * b + 0.5)
  end
  return string.format("#%02x%02x%02x", mix(fr, br), mix(fgc, bgc), mix(fb, bb))
end

return M
