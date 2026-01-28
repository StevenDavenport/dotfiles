# Dotfiles

Minimal dotfiles for Neovim, tmux, and a personal cheat sheet.

## Layout
- `nvim/.config/nvim` -> `~/.config/nvim`
- `tmux/.tmux.conf` -> `~/.tmux.conf`
- `cheatsheet.md` -> `~/cheatsheet.md`

## Install
```bash
./bootstrap.sh
```

## Notes
- Neovim plugins are managed by lazy.nvim; run `:Lazy sync` after install.
- For Telescope live grep: install `ripgrep`.
- Clipboard integration may require `xclip` (X11) or `wl-clipboard` (Wayland).
