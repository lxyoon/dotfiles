#!/usr/bin/env bash
# Symlink dotfiles into $HOME (backing up existing files to *.bak), then install Brewfile apps.
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"

link() {
  local src="$DIR/$1" dest="$HOME/$2"
  mkdir -p "$(dirname "$dest")"
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then echo "ok    $2"; return; fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then mv "$dest" "$dest.bak"; echo "backup $2 -> $2.bak"; fi
  ln -s "$src" "$dest"; echo "link  $2"
}

link zsh/.zshrc    .zshrc
link zsh/.zprofile .zprofile
link git/.gitconfig .gitconfig
link ghostty/config .config/ghostty/config
link agents/AGENTS.md .claude/CLAUDE.md
link agents/AGENTS.md .codex/AGENTS.md

if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
brew bundle --file="$DIR/Brewfile"
echo "Done. Put any secrets/tokens in ~/.zshrc.local (never committed)."
