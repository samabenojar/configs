# Neovim cheat sheet

Leader is **Space**. Press Space and wait to see the which-key popup.
`<leader>?` lists keys that only exist in the current buffer (gitsigns hunk keys, for example).

## Move around

| Keys | What it does |
|---|---|
| `Ctrl-h/j/k/l` | Move between splits |
| `-` | Open the parent directory (Oil) |
| `<leader>ff` | Find files |
| `<leader>fg` | Search text in the project (live grep) |
| `<leader>fb` | Pick an open buffer |
| `<leader>/` | Fuzzy search the current buffer |
| `<leader>fh` | Search help tags |
| `<leader>fs` | Git status picker |
| `<leader>w` | Save |
| `Tab` / `Shift-Tab` | Indent / dedent the current line (normal mode) or the selection (visual mode, selection stays). Insert mode: `Shift-Tab` dedents |

In a terminal, `Tab` and `Ctrl-i` send the same key, so normal-mode `Tab` replaces jump-forward. `Ctrl-o` still jumps back.

## Buffers, windows, tab pages

| Keys | What it does |
|---|---|
| `:ls` | List buffers |
| `]b` / `[b` | Next / previous buffer (nvim default) |
| `[B` / `]B` | First / last buffer |
| `Ctrl-^` | Flip to the alternate buffer |
| `:b name` | Jump to a buffer by partial name |
| `:bd` | Close the buffer |
| `Ctrl-w s` / `Ctrl-w v` | Horizontal / vertical split |
| `Ctrl-w c` | Close the window |
| `:tabnew`, `gt`, `gT` | New tab page, next, previous |
| `:tabclose`, `:tabonly` | Close this tab page, close all others |

A tab page is a saved layout of windows, not a file. `]t` and `[t` are tag-stack keys, not tab keys.

## Code and errors

| Keys | What it does |
|---|---|
| `Ctrl-w d` | Show the full diagnostic under the cursor |
| `]d` / `[d` | Next / previous diagnostic |
| `K` | Hover |
| `Ctrl-]` | Go to definition (LSP via tagfunc). `Ctrl-t` goes back |
| `gra` | Code action |
| `grr` | References |
| `grn` | Rename |
| `<leader>ld` / `lr` / `li` | LSP definitions / references / implementations |
| `<leader>ls` / `lS` | Document / workspace symbols |
| `<leader>le` | LSP diagnostics picker |
| `<leader>xx` / `xX` | Trouble: project / this buffer's diagnostics |
| `<leader>xq` / `xl` | Trouble: quickfix / location list |
| `<leader>cf` | Format. JSON uses `jq` (indent follows `shiftwidth`, 4). Python uses ruff, Lua uses stylua. Formats on save too |
| `:LspRestart`, `:LspInfo`, `:ConformInfo` | Fix a stale server, inspect servers, inspect formatters |

`gd` is the plain text search for a local declaration, except in Markdown where it goes to the definition.
Squiggles need tmux to pass undercurl through (set in `~/.tmux.conf`).

## Run a file

| Keys | What it does |
|---|---|
| `<leader>rr` | Run the current file in a bottom terminal panel |

- **Rust:** `cargo run --bin <file name>` from the crate root for anything under `src/bin/` (nested or flat). `src/main.rs` runs `cargo run`.
- **Python:** `python <file>` from the file's folder, with a `python3` fallback.
- Leave terminal mode with `Ctrl-\ Ctrl-n`, then `:q` to close the panel.

## Git in the buffer (gitsigns)

Signs in the sign column: green added, yellow changed, red deleted, blue untracked. Line numbers are tinted to match. Changed words are highlighted inline. The current line shows faint blame text after half a second.
Untracked files attach too, so new files get hunk keys.

| Keys | What it does |
|---|---|
| `]c` / `[c` | Next / previous hunk |
| `<leader>hp` | Preview the hunk |
| `<leader>hs` / `hr` | Stage / reset the hunk (also works on a visual selection). Reset on an untracked file deletes its lines |
| `<leader>hd` | Diff the file against the index |
| `<leader>hb` | Blame popup for this line |
| `:Gitsigns diffthis HEAD` | Diff the file against the last commit |
| `:Gitsigns preview_hunk_inline` | Show removed lines inline for the hunk under the cursor |
| `:Gitsigns toggle_numhl`, `toggle_word_diff` | Switch the overlays on and off |

## Git panels

| Keys | What it does |
|---|---|
| `<leader>gg` | lazygit |
| `<leader>gf` | lazygit: history of this file |
| `<leader>gl` | lazygit: log |
| `<leader>gd` | CodeDiff: file tree plus side-by-side review. `:tabclose` leaves it |
| `<leader>gw` / `gc` | Switch or delete a worktree / create a worktree |

### Inside lazygit

| Keys | What it does |
|---|---|
| `1` to `5` | Jump to Status, Files, Branches, Commits, Stash |
| `h` / `l` or arrows | Previous / next panel |
| `[` / `]` | Previous / next tab inside a panel |
| `Tab` | Move focus to the diff view. In the staging view it swaps staged and unstaged |
| `Space` | Stage or unstage |
| `Enter` | Open the item |
| `Esc` | Back |
| `?` | Keys for the current panel |
| `q` | Quit |
| `X` | **Conventional commit**: pick a type (`feat`, `fix`, `docs`, ...), an optional scope, then a description. Commits as `type(scope): description` |

`X` lives in `~/.config/lazygit/config.yml`. `z` is undo and `Z` is redo, so don't use them as custom keys.

## Diff two things

| Keys | What it does |
|---|---|
| `nvim -d a b` | Diff two files from the shell |
| `:vert diffsplit other` | Diff against another file |
| `<leader>dt` / `do` | `:diffthis` / `:diffoff!` for two windows |
| `]c` / `[c` | Next / previous change |
| `do` / `dp` | Pull / push a change between the sides (normal mode) |
| `zo` / `zc` | Open / close folded unchanged regions |

Diffs highlight whole changed words (`inline:word`). `git diff HEAD -- file` does the same in the shell.

## Look and feel

- **Theme:** lifestream. Statusline is lualine: mode, branch, file icon, shortened path (`lua/…/utils/file.lua`), diff counts, progress, line and column.
- **Indent guides:** `snacks.indent`, with scope highlight and animation.
- **Current line:** `cursorline` is on.
- **Claude Code:** `<leader>ca` adds the buffer, `cs` sends a visual selection, `ci` shows status, `cy` / `cn` accept or deny a diff.
- **Markdown:** `<leader>mr` toggles rendering.

## tmux

Prefix is **Ctrl-Space**.

| Keys | What it does |
|---|---|
| `Ctrl-Space r` | Reload `~/.tmux.conf` |
| `Ctrl-Space \|` / `-` | Split side by side / stacked, in the same folder |
| `Ctrl-Space h/j/k/l` | Move between panes |
| `Ctrl-Space z` | Zoom a pane |
| `Ctrl-Space d` | Detach. `tmux a` reattaches |
| `Ctrl-Space &` | Close the window (asks first) |
| Copy mode | `v` selects, `Ctrl-v` is a block, `y` copies to the Windows clipboard |

The status bar and panes have no background colour set, so Windows Terminal's opacity shows through.

## Windows Terminal

Opacity is **75**, acrylic off, in `settings.json` on the Ubuntu profile. `Ctrl-Shift-W` closes a tab.
Lower the number for more see-through.

## Lua

- `pairs(t)` loops over every key and value, in no set order.
- `ipairs(t)` loops over a list in order and stops at the first gap.

## Racket (HtDP)

| Key | Action |
| --- | --- |
| `<leader>rr` / `<leader>t` | Run the file / run its tests |
| `<leader>eee` | Evaluate the form at the cursor |
| `<leader>eer` | Evaluate the outermost form |
| `<leader>eeb` | Evaluate the buffer. Errors on function definitions in HtDP files |
| `<leader>eef` | Require the file in the REPL. Does not refresh definitions: save instead |
| `<leader>eew` | Evaluate the word at the cursor |
| `<leader>elv` / `<leader>els` | Open the REPL log in a vertical / horizontal split |
| `<leader>ecs` / `<leader>ecS` | Start / stop the REPL |

After editing, save (which reloads the definitions), then `<leader>eee`.
