# configs

Dotfiles managed with GNU Stow. Each top-level folder is a package.

## New device

```sh
sudo apt install git stow neovim tmux
mkdir -p ~/.config ~/.omp/agent
git clone https://github.com/samabenojar/configs.git ~/projects/configs
cd ~/projects/configs
stow nvim tmux
stow --no-folding omp
```

- Create `~/.config` and `~/.omp/agent` first. If they are missing, Stow folds them into a
  single symlink and other apps write their files into this repo.
- `nvim` is stowed with folding, so `~/.config/nvim` is one symlink to the repo. New plugin
  files created there land in the repo.
- `omp` is stowed with `--no-folding` because omp keeps state (`agent.db`, sessions,
  credentials) in `~/.omp/agent`. That directory stays real. Only the tracked files are
  symlinks. A new file such as an extension under `~/.omp/agent/extensions/` is NOT in the
  repo: create it in `omp/.omp/agent/extensions/` and run `stow --no-folding omp` again.
- Existing targets (for example `~/.tmux.conf`) must be moved aside first.
- omp credentials are not tracked. Log in per device.

## Theme

The `lifestream` colourscheme lives in `nvim/.config/nvim/colors/` and `nvim/.config/nvim/lua/lifestream/`,
with a matching lualine theme. It replaces poimandres in nvim and is the dark theme in omp. Palette
notes, terminal themes (Alacritty, Ghostty, kitty, WezTerm, Windows Terminal) and check scripts are in
`docs/lifestream/`.

## Setups

- **nvim** (`nvim/.config/nvim`): lazy.nvim plugin manager (`lua/config/lazy.lua`, specs in
  `lua/plugins/`). Covers LSP with Mason, blink completion, conform formatting (jq for JSON), gitsigns, oil,
  snacks, lualine, noice, lazygit, codediff, a run runner, image previews, and the claudecode and omp bridges. `lua/config/vscode.lua` loads instead when
  running under VS Code. `lazy-lock.json` pins plugin versions.
- **tmux** (`tmux/.tmux.conf`, helpers in `tmux/.tmux/`): prefix is `Ctrl-Space`. `|` and `-` split
  panes in the current directory, `h/j/k/l` move between panes, `r` reloads. Vi copy mode yanks to
  the Windows clipboard through `~/.tmux/clip.sh` (UTF-8 safe, WSL). Lifestream status bar, a
  state-coloured active pane border, and a focus fade via `focus-fade.sh`. Truecolor and undercurl
  passthrough are set for nvim.
- **omp** (`omp/.omp/agent`): `config.yml` (model roles, theme), `keybindings.yml`, `AGENTS.md`
  (local and cloud model routing), the `lifestream` theme, and extensions in `extensions/`
  (upstream digest, speech toggle, learning capture, nvim bridge).
