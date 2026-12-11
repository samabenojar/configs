-- Measures the Materia colour distribution of syntax highlighting.
-- Percentages are measurements, never quotas: nothing here recolours anything.
local resolve = require("lifestream.resolve")

local M = {}

M.targets = { green = 40, blue = 25, purple = 18, yellow = 12, red = 5 }
local COLOURS = { "green", "blue", "purple", "yellow", "red" }
local CATS = { "green", "blue", "purple", "yellow", "red", "neutral", "other", "annotation" }

local function zero()
  local t = {}
  for _, k in ipairs(CATS) do
    t[k] = 0
  end
  return t
end

local function new_agg()
  return { tok = zero(), chr = zero(), groups = {} }
end

local function add_agg(dst, src)
  for _, k in ipairs(CATS) do
    dst.tok[k] = dst.tok[k] + src.tok[k]
    dst.chr[k] = dst.chr[k] + src.chr[k]
  end
  for colour, gs in pairs(src.groups) do
    dst.groups[colour] = dst.groups[colour] or {}
    for g, n in pairs(gs) do
      dst.groups[colour][g] = (dst.groups[colour][g] or 0) + n
    end
  end
end

local function lsp_capable(buf, timeout)
  return vim.wait(timeout, function()
    for _, cl in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
      if cl.server_capabilities and cl.server_capabilities.semanticTokensProvider then
        return true
      end
    end
    return false
  end, 50)
end

local function semantic_for(buf, row, col, state)
  local sem = resolve.semantic_spans(buf, row, col)
  if #sem > 0 then
    state.applied = state.applied + #sem
  end
  return sem
end

---@return table entry per-file result
local function analyse_buf(buf, label, opts)
  local ft = vim.bo[buf].filetype
  local entry = { file = label, ft = ft, agg = new_agg(), lsp_status = "Tree-sitter only" }
  local state = { applied = 0 }
  local lsp_on = opts.lsp and lsp_capable(buf, opts.lsp_timeout_ms)
  local rows = {}
  local function spans_for(row)
    if not rows[row] then
      rows[row] = resolve.paint_row(buf, row)
    end
    return rows[row]
  end
  local function eff_at(row, col)
    local spans = spans_for(row)
    if lsp_on then
      spans = vim.list_extend(vim.list_slice(spans), semantic_for(buf, row, col, state))
    end
    return resolve.effective(spans, col)
  end

  -- Token weighted: every capture start counts once.
  local seen, starts = {}, {}
  resolve.each_capture(buf, 0, -1, function(_, _, _, r1, c1, r2, c2)
    if r1 == r2 and c1 == c2 then
      return
    end
    local k = r1 .. ":" .. c1
    if not seen[k] then
      seen[k] = true
      starts[#starts + 1] = { r1, c1 }
    end
  end)
  for _, s in ipairs(starts) do
    local eff = eff_at(s[1], s[2])
    local cat = resolve.classify(eff)
    entry.agg.tok[cat] = entry.agg.tok[cat] + 1
    if cat ~= "neutral" and cat ~= "other" and cat ~= "annotation" then
      local g = entry.agg.groups[cat] or {}
      entry.agg.groups[cat] = g
      local name = eff.group or "(Normal)"
      g[name] = (g[name] or 0) + 1
    end
  end
  entry.ntokens = #starts

  -- Character weighted: every non-whitespace character counts once.
  for i, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
    for _, pos in ipairs(vim.str_utf_pos(line)) do
      if not line:sub(pos, pos):match("%s") then
        local cat = resolve.classify(eff_at(i - 1, pos - 1))
        entry.agg.chr[cat] = entry.agg.chr[cat] + 1
      end
    end
  end

  if opts.lsp then
    if lsp_on and state.applied > 0 then
      entry.lsp_status = "applied"
    elseif lsp_on then
      entry.lsp_status = "pending or unavailable (capable client, no semantic highlights observed; Tree-sitter only)"
    end
  end
  return entry
end

---@param opts { paths: (string|integer)[], weight?: string, lsp?: boolean, lsp_timeout_ms?: integer }
function M.run(opts)
  opts = vim.tbl_extend("keep", opts or {}, { weight = "both", lsp = false, lsp_timeout_ms = 4000, paths = {} })
  local report = { opts = opts, files = {}, errors = {}, langs = {}, total = new_agg() }
  for _, p in ipairs(opts.paths) do
    local entry
    if type(p) == "number" then
      local name = vim.api.nvim_buf_get_name(p)
      local ok, parser = pcall(vim.treesitter.get_parser, p)
      if ok and parser then
        parser:parse(true)
        entry = analyse_buf(p, name ~= "" and name or "[buffer]", opts)
      else
        report.errors[#report.errors + 1] = ("%s: no Tree-sitter parser for %s"):format(name, vim.bo[p].filetype)
      end
    else
      local buf, _, err = resolve.open_scratch(p)
      if buf then
        entry = analyse_buf(buf, p, opts)
        vim.api.nvim_buf_delete(buf, { force = true })
      else
        report.errors[#report.errors + 1] = err
      end
    end
    if entry then
      report.files[#report.files + 1] = entry
      report.langs[entry.ft] = report.langs[entry.ft] or new_agg()
      add_agg(report.langs[entry.ft], entry.agg)
      add_agg(report.total, entry.agg)
    end
  end
  return report
end

local function pcts(counts)
  local sum = 0
  for _, k in ipairs(COLOURS) do
    sum = sum + counts[k]
  end
  local out = {}
  for _, k in ipairs(COLOURS) do
    out[k] = sum > 0 and counts[k] * 100 / sum or 0
  end
  return out, sum
end

local function table_lines(agg, weight)
  local tp, chp = pcts(agg.tok), pcts(agg.chr)
  local show_t, show_c = weight ~= "chars", weight ~= "tokens"
  local head = "colour  target"
  if show_t then
    head = head .. "  tokens%"
  end
  if show_c then
    head = head .. "  chars%"
  end
  local ref = show_c and "chars" or "tokens"
  head = head .. ("  delta (%s)"):format(ref)
  local lines = { head }
  for _, k in ipairs(COLOURS) do
    local row = ("%-7s %6d"):format(k, M.targets[k])
    if show_t then
      row = row .. ("  %7.1f"):format(tp[k])
    end
    if show_c then
      row = row .. ("  %6.1f"):format(chp[k])
    end
    local delta = (show_c and chp[k] or tp[k]) - M.targets[k]
    lines[#lines + 1] = row .. ("  %+.1f"):format(delta)
  end
  return lines, tp, chp
end

local function responsible(agg, weight)
  local _, tp, chp = table_lines(agg, weight)
  local lines = {}
  for _, k in ipairs(COLOURS) do
    local over = math.max(tp[k], chp[k]) - M.targets[k] > 10
    if k == "red" or k == "purple" or k == "yellow" or over then
      local gs, total = {}, 0
      for g, n in pairs(agg.groups[k] or {}) do
        gs[#gs + 1] = { g, n }
        total = total + n
      end
      table.sort(gs, function(a, b)
        if a[2] ~= b[2] then
          return a[2] > b[2]
        end
        return a[1] < b[1]
      end)
      lines[#lines + 1] = ("  %s (%d tokens)%s"):format(k, total, over and " [over target by more than 10 points]" or "")
      for i = 1, math.min(8, #gs) do
        lines[#lines + 1] = ("    %-40s %5d  %5.1f%%"):format(gs[i][1], gs[i][2], gs[i][2] * 100 / total)
      end
    end
  end
  return lines
end

---@return string[]
function M.format(report)
  local weight = report.opts.weight
  local out = { "== Per file ==" }
  for _, e in ipairs(report.files) do
    local tp = pcts(e.agg.tok)
    local parts = {}
    for _, k in ipairs(COLOURS) do
      parts[#parts + 1] = ("%s %.1f%%"):format(k, tp[k])
    end
    out[#out + 1] = ("%s (%s) tokens=%d"):format(e.file, e.ft, e.ntokens)
    out[#out + 1] = "  LSP semantic tokens: " .. e.lsp_status
    out[#out + 1] = "  token %: " .. table.concat(parts, "  ")
  end
  for _, err in ipairs(report.errors) do
    out[#out + 1] = err
  end

  local langs = vim.tbl_keys(report.langs)
  table.sort(langs)
  out[#out + 1] = ""
  out[#out + 1] = "== Per language =="
  for _, l in ipairs(langs) do
    out[#out + 1] = l
    for _, line in ipairs(table_lines(report.langs[l], weight)) do
      out[#out + 1] = "  " .. line
    end
  end

  out[#out + 1] = ""
  out[#out + 1] = "== Aggregate =="
  for _, line in ipairs(table_lines(report.total, weight)) do
    out[#out + 1] = line
  end
  local t = report.total
  out[#out + 1] = ("other chromatic: %d tokens, %d chars; neutral: %d tokens, %d chars; annotation: %d tokens, %d chars"):format(
    t.tok.other, t.chr.other, t.tok.neutral, t.chr.neutral, t.tok.annotation, t.chr.annotation
  )

  out[#out + 1] = ""
  out[#out + 1] = "== Responsible captures (token weighted) =="
  out[#out + 1] = "aggregate"
  vim.list_extend(out, responsible(report.total, weight))
  for _, l in ipairs(langs) do
    out[#out + 1] = l
    vim.list_extend(out, responsible(report.langs[l], weight))
  end
  return out
end

return M
