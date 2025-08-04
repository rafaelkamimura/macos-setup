#!/bin/bash

# Minimal setup script - only essential tools and configs
# For when you need a quick development environment

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

print_step() {
    echo -e "${BLUE}==>${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_step "Starting minimal setup..."

# Install Homebrew if needed
if ! command -v brew &> /dev/null; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    if [[ -f "/opt/homebrew/bin/brew" ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
fi

# Essential tools only
brew install git gh neovim tmux ripgrep fd fzf

# Create directories
mkdir -p ~/github ~/.config

# Clone configurations
git clone https://github.com/rafaelkamimura/dotfiles.git ~/github/dotfiles || true
git clone https://github.com/rafaelkamimura/nvim-config.git ~/.config/nvim || true

# Link essential dotfiles
ln -sf ~/github/dotfiles/.zshrc ~/.zshrc
ln -sf ~/github/dotfiles/.tmux.conf ~/.tmux.conf
ln -sf ~/github/dotfiles/.gitconfig ~/.gitconfig

print_success "Minimal setup complete!"
echo "Run ./setup.sh for full installation"