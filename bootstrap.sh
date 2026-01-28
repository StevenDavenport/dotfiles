#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_file() {
  local src="$1"
  local dest="$2"

  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    local backup="${dest}.bak.$(date +%Y%m%d%H%M%S)"
    mv "$dest" "$backup"
    echo "Backed up $dest -> $backup"
  fi

  mkdir -p "$(dirname "$dest")"
  ln -sf "$src" "$dest"
  echo "Linked $dest -> $src"
}

# nvim
link_file "$ROOT_DIR/nvim/.config/nvim" "$HOME/.config/nvim"

# tmux
link_file "$ROOT_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"

# cheatsheet
link_file "$ROOT_DIR/cheatsheet.md" "$HOME/cheatsheet.md"

echo "Done."
