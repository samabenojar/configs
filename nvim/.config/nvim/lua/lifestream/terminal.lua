local M = {}

function M.apply()
  for i, hex in ipairs(require("lifestream.palette").ansi) do
    vim.g["terminal_color_" .. (i - 1)] = hex
  end
end

return M
