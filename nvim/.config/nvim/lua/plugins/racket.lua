return {
    {
        "wlangstroth/vim-racket",
        ft = "racket",
        -- Without this, `#lang htdp/bsl` gets filetype "htdpbsl". Setting the dict replaces
        -- the plugin's defaults, so they are repeated here.
        init = function()
            local dict = {
                ["racket/base"] = "racket",
                ["typed/racket"] = "racket",
                ["typed/racket/base"] = "racket",
                br = "racket",
                ["br/quicklang"] = "racket",
                ["scribble/base"] = "scribble",
                ["scribble/manual"] = "scribble",
            }
            for _, lang in ipairs({ "bsl", "bsl+", "isl", "isl+", "asl" }) do
                dict["htdp/" .. lang] = "racket"
            end
            vim.g.racket_hash_lang_dict = dict
        end,
    },
    {
        "guns/vim-sexp",
        ft = { "racket", "scheme", "clojure", "lisp" },
        -- vim-sexp's default filetype list omits racket, so it would attach no mappings there.
        init = function()
            vim.g.sexp_filetypes = "clojure,scheme,lisp,timl,racket"
            vim.api.nvim_create_autocmd("FileType", {
                pattern = { "clojure", "scheme", "lisp", "timl", "racket" },
                callback = function(ev)
                    -- Scheduled so that vim-sexp's own FileType handler has created the mappings.
                    vim.schedule(function()
                        if vim.api.nvim_buf_is_valid(ev.buf) then
                            require("config.sexp_descriptions")(ev.buf)
                        end
                    end)
                end,
            })
        end,
    },
    -- REPL evaluation; its mappings sit under <leader>e (<leader>eee evaluates the form at the cursor).
    {
        "Olical/conjure",
        ft = { "racket", "scheme", "clojure", "lisp" },
        init = function()
            vim.g["conjure#mapping#prefix"] = "<leader>e"
        end,
        config = function()
            -- Conjure appends "(flush-output)" to every Racket eval. The HtDP teaching languages
            -- do not define it, so each eval would end in an error; strip it for those buffers.
            local stdio = require("conjure.remote.stdio")
            local start = stdio.start
            stdio.start = function(opts)
                local repl = start(opts)
                local send = repl.send
                repl.send = function(msg, ...)
                    local first = vim.api.nvim_buf_get_lines(0, 0, 1, false)[1] or ""
                    if first:find("^#lang htdp/") then
                        msg = msg:gsub("\n%(flush%-output%)$", "\n")
                    end
                    return send(msg, ...)
                end
                return repl
            end
            -- Conjure only re-enters a module on BufEnter, so evals after a save would see the old definitions.
            vim.api.nvim_create_autocmd("BufWritePost", {
                pattern = "*.rkt",
                callback = function()
                    require("conjure.client.racket.stdio").enter()
                end,
            })
        end,
    },
}
