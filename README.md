# configs

Dotfiles managed with GNU Stow. Each top-level folder is a package.

```sh
sudo apt install git stow neovim tmux
mkdir -p ~/.omp/agent
git clone https://github.com/samabenojar/configs.git ~/projects/configs
cd ~/projects/configs && stow --no-folding nvim tmux omp
```

Existing targets (for example `~/.tmux.conf`) must be moved aside first. omp state
(`agent.db`, sessions, credentials) is deliberately not tracked. Log in per device.
