local function open_terminal(cmd, cwd)
    Snacks.terminal.open(cmd, {
        cwd = cwd,
        auto_close = false,
        win = {
            position = "bottom",
            height = 0.3,
            -- use the transparent Normal instead of the solid SnacksNormal float colour
            wo = { winhighlight = "Normal:Normal,NormalNC:Normal" },
        },
    })
end

local function racket_file(action)
    local file = vim.api.nvim_buf_get_name(0)
    if file == "" then
        vim.notify(action .. ": buffer has no file", vim.log.levels.WARN)
        return
    end
    if vim.bo.modified then
        vim.cmd("write")
    end
    return file
end

local function test_racket_file()
    local file = racket_file("Test")
    if file then
        open_terminal({ "raco", "test", file }, vim.fs.dirname(file))
    end
end

local function run_current_file()
    local file = vim.api.nvim_buf_get_name(0)
    if file == "" then
        vim.notify("Run: buffer has no file", vim.log.levels.WARN)
        return
    end
    if vim.bo.modified then
        vim.cmd("write")
    end

    local cmd, cwd

    if vim.bo.filetype == "rust" then
        cwd = vim.fs.root(file, "Cargo.toml")
        if not cwd then
            vim.notify("Run: no Cargo.toml above this file", vim.log.levels.WARN)
            return
        end
        local rel = file:sub(#cwd + 2)
        if rel:find("^src/bin/") then
            -- Cargo.toml names each bin after its file stem, nested or not.
            cmd = { "cargo", "run", "--bin", vim.fn.fnamemodify(file, ":t:r") }
        elseif rel == "src/main.rs" then
            cmd = { "cargo", "run" }
        else
            vim.notify("Run: " .. rel .. " is not a bin or src/main.rs", vim.log.levels.WARN)
            return
        end
    elseif vim.bo.filetype == "python" then
        cwd = vim.fs.dirname(file)
        cmd = { vim.fn.executable("python") == 1 and "python" or "python3", file }
    elseif vim.bo.filetype == "racket" then
        cwd = vim.fs.dirname(file)
        cmd = { "racket", file }
    else
        vim.notify("Run: no runner for filetype '" .. vim.bo.filetype .. "'", vim.log.levels.WARN)
        return
    end

    open_terminal(cmd, cwd)
end

return {
    "folke/snacks.nvim",
    keys = {
        { "<leader>rr", run_current_file, desc = "Run current file" },
        -- Racket buffers: <leader>t runs the file's tests.
        { "<leader>t", test_racket_file, ft = "racket", desc = "Racket: run tests (raco test)" },
    },
}
