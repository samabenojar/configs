return {
    "l3aro/omp.nvim",
    version = "*",
    config = function()
        -- omp.nvim passes oil:// buffer names through as file paths.
        -- Reference the directory instead (oil lines are a listing, not file content).
        local Context = require("omp_nvim.context")

        local function oil_dir_reference(buf)
            local dir = vim.api.nvim_buf_get_name(buf):match("^oil://(.*)$")
            if not dir then
                return nil
            end
            local ok, oil = pcall(require, "oil")
            dir = (ok and oil.get_current_dir(buf)) or dir
            return "@" .. vim.fn.fnamemodify(dir, ":~:.")
        end

        local range_reference = Context.range_reference
        function Context.range_reference(buf, from, to)
            return oil_dir_reference(buf) or range_reference(buf, from, to)
        end

        local buffer_reference = Context.buffer_reference
        function Context.buffer_reference(buf)
            return oil_dir_reference(buf) or buffer_reference(buf)
        end

        local file = Context.file
        function Context:file()
            local ref = oil_dir_reference(self.buf)
            return ref and ref:sub(2) or file(self)
        end
    end,
}
