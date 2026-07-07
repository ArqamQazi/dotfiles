#!/bin/bash
# install.sh - Sets up the dotfiles by creating symlinks

# Get the absolute path to the dotfiles directory
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Setting up dotfiles from $DOTFILES_DIR..."

# 1. Symlink .zshrc
echo "Symlinking .zshrc..."
ln -sfn "$DOTFILES_DIR/.zshrc" ~/.zshrc

# 2. Symlink kanata
echo "Symlinking kanata config..."
mkdir -p ~/.config
ln -sfn "$DOTFILES_DIR/kanata" ~/.config/kanata

# 3. Symlink fonts
echo "Symlinking fonts..."
mkdir -p ~/.local/share
ln -sfn "$DOTFILES_DIR/fonts" ~/.local/share/fonts

# Update font cache
if command -v fc-cache &> /dev/null; then
    echo "Updating font cache..."
    fc-cache -f -v > /dev/null
fi

echo "Done! Dotfiles have been successfully linked."
