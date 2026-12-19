#!/usr/bin/env bash
set -e

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Setting up dotfiles from $DOTFILES"

# nvim
if [ -e "$HOME/.config/nvim" ] && [ ! -L "$HOME/.config/nvim" ]; then
  echo "Backing up existing ~/.config/nvim to ~/.config/nvim.bak"
  mv "$HOME/.config/nvim" "$HOME/.config/nvim.bak"
fi
mkdir -p "$HOME/.config"
ln -sfn "$DOTFILES/nvim" "$HOME/.config/nvim"
echo "Linked ~/.config/nvim -> $DOTFILES/nvim"

# tmux
if [ -e "$HOME/.tmux.conf" ] && [ ! -L "$HOME/.tmux.conf" ]; then
  echo "Backing up existing ~/.tmux.conf to ~/.tmux.conf.bak"
  mv "$HOME/.tmux.conf" "$HOME/.tmux.conf.bak"
fi
ln -sf "$DOTFILES/tmux/.tmux.conf" "$HOME/.tmux.conf"
echo "Linked ~/.tmux.conf -> $DOTFILES/tmux/.tmux.conf"

# bash
# Match the source line whether it uses the absolute path or a $HOME-relative one
BASHRC_SRC="$DOTFILES/bash/.bashrc"
BASHRC_SRC_HOME="${BASHRC_SRC/#$HOME/\$HOME}"
if ! grep -qF -e "$BASHRC_SRC" -e "$BASHRC_SRC_HOME" "$HOME/.bashrc"; then
  echo "" >> "$HOME/.bashrc"
  echo "# Dotfiles" >> "$HOME/.bashrc"
  echo "[ -f \"$DOTFILES/bash/.bashrc\" ] && source \"$DOTFILES/bash/.bashrc\"" >> "$HOME/.bashrc"
  echo "Added source line to ~/.bashrc"
else
  echo "~/.bashrc already sources $DOTFILES/bash/.bashrc"
fi

# claude global instructions
mkdir -p "$HOME/.claude"
if [ -e "$HOME/.claude/CLAUDE.md" ] && [ ! -L "$HOME/.claude/CLAUDE.md" ]; then
  echo "Backing up existing ~/.claude/CLAUDE.md to ~/.claude/CLAUDE.md.bak"
  mv "$HOME/.claude/CLAUDE.md" "$HOME/.claude/CLAUDE.md.bak"
fi
ln -sf "$DOTFILES/claude/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
echo "Linked ~/.claude/CLAUDE.md -> $DOTFILES/claude/CLAUDE.md"

# claude skills
mkdir -p "$HOME/.claude/skills"
if [ -e "$HOME/.claude/skills/nvim-cheatsheet" ] && [ ! -L "$HOME/.claude/skills/nvim-cheatsheet" ]; then
  echo "Backing up existing ~/.claude/skills/nvim-cheatsheet to ~/.claude/skills/nvim-cheatsheet.bak"
  mv "$HOME/.claude/skills/nvim-cheatsheet" "$HOME/.claude/skills/nvim-cheatsheet.bak"
fi
ln -sfn "$DOTFILES/claude/skills/nvim-cheatsheet" "$HOME/.claude/skills/nvim-cheatsheet"
echo "Linked ~/.claude/skills/nvim-cheatsheet -> $DOTFILES/claude/skills/nvim-cheatsheet"

# tpm
TPM_DIR="$HOME/.tmux/plugins/tpm"
if [ ! -d "$TPM_DIR" ]; then
  echo "Installing TPM..."
  git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
  echo "Installed TPM at $TPM_DIR"
else
  echo "TPM already installed"
fi

echo "Done. Reload shell with: source ~/.bashrc"
