-- Effective-highlight resolver. Mirrors vim.treesitter.highlighter (nvim 0.12):
-- capture range via get_range (honours #offset!), intersection with each
-- tree's included regions, group `@name.lang`, priority (metadata or 100,
-- +1 for `nospell`), per-tree increasing subpriority. The 0.12.6 highlighter
-- has no other priority adjustment (a `conceal` capture does not change priority).
local Range = require("vim.treesitter._range")

local M = {}

-- The installed parser is `bash`; headless runs have no nvim-treesitter to alias `sh`.
vim.treesitter.language.register("bash", { "sh" })

local pal = require("lifestream.palette").base

local function num(hex)
  return tonumber(hex:sub(2), 16)
end

--- Create a scratch buffer for `path` with a parsed parser (injections included).
---@return integer|nil buf, string|nil lang, vim.treesitter.LanguageTree|string|nil parser_or_err
function M.open_scratch(path)
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.fn.readfile(path))
  local ft = vim.filetype.match({ filename = path, buf = buf })
  vim.bo[buf].filetype = ft or ""
  local lang = ft and vim.treesitter.language.get_lang(ft)
  local ok, parser
  if lang then
    ok, parser = pcall(vim.treesitter.get_parser, buf, lang)
  end
  if not lang or not ok or parser == nil then
    vim.api.nvim_buf_delete(buf, { force = true })
    return nil, nil, ("%s: no Tree-sitter parser for %s"):format(path, ft or "unknown")
  end
  parser:parse(true)
  return buf, lang, parser
end

--- Visit every capture the highlighter would paint in rows [row, row_end).
--- cb(group, priority, sub, r1, c1, r2, c2, node, metadata)
local function each_capture(buf, row, row_end, cb)
  if row_end < 0 then
    row_end = vim.api.nvim_buf_line_count(buf)
  end
  local parser = vim.treesitter.get_parser(buf)
  local sub = 0
  parser:for_each_tree(function(tstree, ltree)
    sub = sub + 1
    local lang = ltree:lang()
    local query = vim.treesitter.query.get(lang, "highlights")
    if not query then
      return
    end
    local regions = tstree:included_ranges(true)
    for id, node, metadata in query:iter_captures(tstree:root(), buf, row, row_end) do
      local name = query.captures[id]
      if name:sub(1, 1) ~= "_" then
        local meta = metadata[id]
        local priority = (vim._tointeger(metadata.priority or (meta and meta.priority)) or vim.hl.priorities.treesitter)
          + (name == "nospell" and 1 or 0)
        local outer = vim.treesitter.get_range(node, buf, meta)
        for _, region in ipairs(regions) do
          local isect = Range.intersection(region, outer)
          if isect then
            local r1, c1, r2, c2 = Range.unpack4(isect)
            cb("@" .. name .. "." .. lang, priority, sub, r1, c1, r2, c2)
          end
        end
      end
    end
  end)
end

M.each_capture = each_capture

--- Spans painted on `row`, clipped to the row.
---@return table[] { sc, ec, group, priority, sub, seq }
function M.paint_row(buf, row)
  local spans = {}
  each_capture(buf, row, row + 1, function(group, priority, sub, r1, c1, r2, c2)
    if r1 <= row and r2 >= row then
      local sc = r1 < row and 0 or c1
      local ec = r2 > row and math.huge or c2
      if sc ~= ec then
        spans[#spans + 1] = { sc, ec, group, priority, sub, #spans + 1 }
      end
    end
  end)
  return spans
end

--- Applied semantic-token spans at a position (only what is currently on the buffer).
function M.semantic_spans(buf, row, col)
  local pos = vim.inspect_pos(buf, row, col, { syntax = false, treesitter = false, extmarks = false, semantic_tokens = true })
  local spans = {}
  for _, e in ipairs(pos.semantic_tokens or {}) do
    spans[#spans + 1] = {
      col, col + 1, e.opts.hl_group, e.opts.priority or vim.hl.priorities.semantic_tokens, 0, math.huge,
    }
  end
  return spans
end

--- Foreground of a group following the dotted fallback chain.
---@return integer|nil
function M.group_fg(name)
  local n = name
  while n and n ~= "" do
    local t = vim.api.nvim_get_hl(0, { name = n, link = false, create = false })
    if t.fg then
      return t.fg
    end
    if next(t) then
      return nil
    end
    n = n:match("^(.*)%.[^.]*$")
  end
  return nil
end

local function normal_fg()
  return vim.api.nvim_get_hl(0, { name = "Normal", link = false, create = false }).fg
end

---@return { group: string|nil, fg: integer|nil }
function M.effective(spans, col)
  local cands = {}
  for _, s in ipairs(spans) do
    if s[1] <= col and col < s[2] then
      cands[#cands + 1] = s
    end
  end
  table.sort(cands, function(a, b)
    if a[4] ~= b[4] then
      return a[4] < b[4]
    end
    if a[5] ~= b[5] then
      return a[5] < b[5]
    end
    return a[6] < b[6]
  end)
  for i = #cands, 1, -1 do
    local fg = M.group_fg(cands[i][3])
    if fg then
      return { group = cands[i][3], fg = fg }
    end
  end
  return { group = nil, fg = normal_fg() }
end

function M.at(buf, row, col, opts)
  local spans = M.paint_row(buf, row)
  if opts and opts.lsp then
    vim.list_extend(spans, M.semantic_spans(buf, row, col))
  end
  return M.effective(spans, col)
end

local annotation = { "@comment.error", "@comment.warning", "@comment.todo", "@comment.note", "@diff" }

local by_fg
local function build_fg()
  by_fg = {}
  for _, k in ipairs({ "green", "blue", "purple", "yellow", "red" }) do
    by_fg[num(pal[k])] = k
  end
  for _, k in ipairs({ "fg", "fg_dim", "muted", "dim", "border", "border_muted" }) do
    by_fg[num(pal[k])] = "neutral"
  end
end

---@return "green"|"blue"|"purple"|"yellow"|"red"|"neutral"|"other"|"annotation"
function M.classify(eff)
  local g = eff.group
  if g then
    for _, a in ipairs(annotation) do
      if g == a or g:sub(1, #a + 1) == a .. "." then
        return "annotation"
      end
    end
  end
  if not by_fg then
    build_fg()
  end
  return by_fg[eff.fg] or "other"
end

---@return "excluded"
function M.classify_ui(group)
  assert(group:sub(1, 1) ~= "@", "classify_ui is for non-@ groups")
  return "excluded"
end

return M
