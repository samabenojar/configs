#!/usr/bin/env bash
# Compare the analyser's character-weighted counts with what Neovim actually paints.
# Oracle: tmux captures the rendered truecolor screen. Usage: validate-analyzer.sh [--cells]
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NVIM_DIR="$HERE/../../nvim/.config/nvim"
CELLS=0
[[ "${1:-}" == "--cells" ]] && CELLS=1
FIXTURES=("$HERE/samples/oracle.lua" "$HERE/samples/oracle.md")
STATUS=0

tmux set -g default-terminal tmux-256color >/dev/null 2>&1 || true
tmux set -ga terminal-overrides ',*:Tc' >/dev/null 2>&1 || true
tmux set -ga terminal-features ',*:RGB' >/dev/null 2>&1 || true

for fixture in "${FIXTURES[@]}"; do
  tmp="$(mktemp)"
  tmux kill-session -t lsoracle 2>/dev/null || true
  tmux new-session -d -s lsoracle -x 120 -y 40 \
    "TERM=tmux-256color COLORTERM=truecolor nvim -u NONE -i NONE --cmd 'set rtp^=$NVIM_DIR' --cmd 'set termguicolors' -c 'set nonumber norelativenumber signcolumn=no laststatus=0 noruler noshowcmd noshowmode cmdheight=0 conceallevel=0' -c 'lua require(\"lifestream\").setup({transparent=false}); vim.cmd.colorscheme(\"lifestream\"); vim.bo.filetype = vim.filetype.match({ buf = 0, filename = vim.api.nvim_buf_get_name(0) }); vim.treesitter.start()' '$fixture'"
  sleep 1.5
  tmux capture-pane -t lsoracle -e -p > "$tmp"
  tmux kill-session -t lsoracle
  nlines="$(wc -l < "$fixture")"
  expected="$(nvim --headless -u NONE -l "$HERE/analyze.lua" --json "$fixture" 2>&1)"
  if ! python3 - "$tmp" "$nlines" "$expected" "$CELLS" "$(basename "$fixture")" <<'PY'
import json, re, sys
cap, nlines, expected, cells, name = sys.argv[1], int(sys.argv[2]), json.loads(sys.argv[3]), sys.argv[4] == "1", sys.argv[5]
names = {"83d6a2": "green", "82b9eb": "blue", "c5a0ea": "purple", "e8ca82": "yellow", "e58d99": "red"}
counts = dict.fromkeys(names.values(), 0)
dump = []
tok = re.compile(r"\x1b\[([0-9;]*)m|\x1b\[[0-9;?]*[A-Za-z]|\x1b\].*?(?:\x07|\x1b\\)|(.)", re.S)
for row, line in enumerate(open(cap, encoding="utf-8").read().split("\n")[:nlines]):
    fg, col = None, 0
    for m in tok.finditer(line):
        if m.group(2) is None:
            if m.group(1) is None:
                continue
            p = [int(x) if x else 0 for x in m.group(1).split(";")] or [0]
            i = 0
            while i < len(p):
                if p[i] == 0:
                    fg = None
                elif p[i] == 39:
                    fg = None
                elif p[i] == 38 and i + 1 < len(p) and p[i + 1] == 2 and i + 4 < len(p):
                    fg = "%02x%02x%02x" % tuple(p[i + 2:i + 5]); i += 4
                elif p[i] == 38 and i + 1 < len(p) and p[i + 1] == 5:
                    fg = "idx"; i += 2
                i += 1
            continue
        ch = m.group(2)
        if not ch.isspace() and fg in names:
            counts[names[fg]] += 1
            dump.append("%d,%d,%s,#%s" % (row, col, ch, fg))
        col += 1
if counts == expected:
    print("MATCH %s %s" % (name, json.dumps(counts)))
else:
    print("MISMATCH %s\n  screen:   %s\n  analyser: %s" % (name, json.dumps(counts), json.dumps(expected)))
    if cells:
        print("\n".join(dump))
    sys.exit(1)
PY
  then
    STATUS=1
  fi
  rm -f "$tmp"
done

if [[ $STATUS -eq 0 ]]; then echo MATCH; fi
exit $STATUS
