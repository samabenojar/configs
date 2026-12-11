local M = {}

function M.setup(opts)
  require("lifestream.config").setup(opts)
end

function M.load()
  local config = require("lifestream.config")
  local opts = config.options
  local c = require("lifestream.palette").get(opts)

  if vim.g.colors_name then
    vim.cmd("highlight clear")
  end
  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "lifestream"

  local hl = require("lifestream.highlights").get(c, opts)
  for name, enabled in pairs(opts.integrations) do
    if enabled then
      hl = vim.tbl_extend("force", hl, require("lifestream.integrations." .. name)(c, opts))
    end
  end
  if opts.on_highlights then
    opts.on_highlights(hl, c)
  end
  for name, def in pairs(hl) do
    vim.api.nvim_set_hl(0, name, def)
  end

  if opts.terminal_colors then
    require("lifestream.terminal").apply()
  end

  if not M._cmd then
    M._cmd = true
    vim.api.nvim_create_user_command("LifestreamAnalyze", function(a)
      local an = require("lifestream.analysis")
      local run_opts = { weight = "both", lsp = false }
      if #a.fargs == 0 then
        run_opts.paths = { vim.api.nvim_get_current_buf() }
        run_opts.lsp = true
      else
        local paths = {}
        for _, arg in ipairs(a.fargs) do
          if vim.fn.isdirectory(arg) == 1 then
            for _, name in ipairs(vim.fn.readdir(arg)) do
              local f = vim.fs.joinpath(arg, name)
              if vim.fn.isdirectory(f) == 0 and vim.filetype.match({ filename = f }) then
                paths[#paths + 1] = f
              end
            end
          else
            paths[#paths + 1] = arg
          end
        end
        run_opts.paths = paths
      end
      vim.api.nvim_echo({ { table.concat(an.format(an.run(run_opts)), "\n") } }, true, {})
    end, { nargs = "*", complete = "file" })
  end
end

return M
