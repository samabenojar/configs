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
