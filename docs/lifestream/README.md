# Lifestream

Materia-based colour scheme for Neovim, the omp agent harness, and terminals. Palette, semantic mapping, omp ladders, and measurements: [PALETTE.md](PALETTE.md).

## Install

The `nvim` and `omp` packages live in `~/projects/configs` and are managed with Stow.

```sh
cd ~/projects/configs
stow nvim
stow --no-folding omp
```

If `~/.config/nvim` or `~/.omp/agent` already hold real files rather than symlinks, Stow reports a conflict. Copy the changed files in instead (`nvim/.config/nvim/` over `~/.config/nvim/`, and `omp/.omp/agent/themes/lifestream.json` into `~/.omp/agent/themes/`). Do not use `--adopt`.

The Neovim config loads the scheme from `init.lua` after lazy.nvim:

```lua
require("lifestream").setup({ transparent = true })
vim.cmd.colorscheme("lifestream")
```

After removing the old `poimandres` plugin spec, run `:Lazy clean` to delete the plugin.

Use from another config with lazy.nvim:

```lua
{ dir = "~/projects/configs/nvim/.config/nvim", name = "lifestream", lazy = false, priority = 1000,
  config = function() require("lifestream").setup({ transparent = true }); vim.cmd.colorscheme("lifestream") end }
```

## Options

| option | default | meaning |
|---|---|---|
| `transparent` | `true` | window-filling backgrounds are `NONE`; floats and line highlights stay opaque. `false` paints `#111820` |
| `italics` | `{ comments = true, keywords = false, parameters = false }` | italic per group family |
| `comment_style` | `"normal"` | `"normal"` muted, `"dim"` dim, `"bright"` `#8AA3A4` |
| `dim_inactive` | `true` | inactive windows use `fg_dim` (and `bg_dim` when not transparent) |
| `contrast` | `"normal"` | `"normal"`, `"high"`, `"low"` |
| `terminal_colors` | `true` | sets `vim.g.terminal_color_0..15` |
| `integrations` | all `true` | `telescope snacks blink cmp gitsigns trouble which_key oil render_markdown lazy mason` |
| `on_colors` | `nil` | `function(c)` mutates the palette copy |
| `on_highlights` | `nil` | `function(hl, c)` edits the highlight table before it is applied |

A lualine theme ships as `theme = "lifestream"`.

## omp theme

Set `theme.dark: lifestream` in `~/.omp/agent/config.yml`, or choose it in `/settings` under Appearance. The status bar context meter runs green, yellow, purple, red.

## Terminals

Palettes for Windows Terminal, Alacritty, kitty, WezTerm, and Ghostty are in `terminal/`.

## Testing

Run from `~/projects/configs`.

```sh
# Palette, omp theme, and terminal files agree
nvim --headless -u NONE -l docs/lifestream/check-palette.lua          # OK
# Semantic rules (25 token cases + 5 non-syntax assertions)
nvim --headless -u NONE -l docs/lifestream/check-semantics.lua        # PASS 30
# Analyser matches the rendered screen (needs tmux); add --cells to list cells on mismatch
bash docs/lifestream/validate-analyzer.sh                             # MATCH
# Measure files
nvim --headless -l docs/lifestream/analyze.lua docs/lifestream/samples/sample.py
```

In Neovim, `:LifestreamAnalyze [file|dir ...]` reports the distribution; with no arguments it analyses the current buffer in place and uses semantic tokens when a language server has delivered them.

## Analysis limitations

- Samples measure Tree-sitter only unless a language server is running. Fresh headless buffers rarely have semantic tokens, so groups that only the server sets (`@lsp.type.*`, `@lsp.typemod.*`) are under-represented.
- LSP status per file is one of: `applied` (semantic-token highlights were present and included), `pending or unavailable` (a capable client is attached but no semantic highlights were observed), or `Tree-sitter only` (no semantic-token data used).
- The token-weighted figure counts each highlights-query capture start once; multi-line captures count once. The character-weighted figure counts every non-whitespace character once by its effective group.
- Annotations (`@comment.error|warning|todo|note`, `@diff.*`) and all non-`@` UI groups are excluded from the five-colour percentages and reported as counts.
- Capture ranges are intersected with each tree's included regions, as Neovim does, so injected languages (for example code blocks in Markdown) are measured correctly. Neovim 0.12.6's highlighter adjusts priority only for `nospell`; a capture's `conceal` setting does not change it, and the analyser does not model conceal.
