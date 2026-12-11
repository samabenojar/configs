local function short_path()
    local p = vim.fn.expand("%:.")
    if p == "" then
        return "[No Name]"
    end
    local parts = vim.split(p, "/", { plain = true })
    if #parts > 3 then
        p = parts[1] .. "/…/" .. parts[#parts - 1] .. "/" .. parts[#parts]
    end
    if vim.bo.modified then
        p = p .. " ●"
    end
    return p
end

return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        options = {
            theme = "lifestream",
            globalstatus = true,
            component_separators = "",
            section_separators = { left = "", right = "" },
        },
        sections = {
            lualine_a = { "mode" },
            lualine_b = { "branch" },
            lualine_c = {
                { "filetype", icon_only = true, padding = { left = 1, right = 0 } },
                short_path,
                "diagnostics",
            },
            lualine_x = { "diff" },
            lualine_y = { "progress" },
            lualine_z = { "location" },
        },
    },
}
