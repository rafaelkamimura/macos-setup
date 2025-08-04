#!/bin/bash

# Update script for macOS development environment
# Updates all installed packages and pulls latest configurations

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_step() {
    echo -e "${BLUE}==>${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_step "Starting system update..."

# Update Homebrew
print_step "Updating Homebrew..."
brew update
brew upgrade
brew cleanup
print_success "Homebrew updated"

# Update dotfiles
print_step "Updating dotfiles..."
if [[ -d "$HOME/github/dotfiles" ]]; then
    cd ~/github/dotfiles
    git pull
    print_success "Dotfiles updated"
else
    print_warning "Dotfiles repository not found"
fi

# Update Neovim configuration
print_step "Updating Neovim configuration..."
if [[ -d "$HOME/.config/nvim" ]]; then
    cd ~/.config/nvim
    git pull
    print_success "Neovim configuration updated"
else
    print_warning "Neovim configuration not found"
fi

# Update Claude configuration
print_step "Updating Claude configuration..."
if [[ -d "$HOME/github/claude-config" ]]; then
    cd ~/github/claude-config
    git pull
    
    # Re-copy configuration files
    cp ~/github/claude-config/settings.json ~/.claude/settings.json
    cp -r ~/github/claude-config/agents ~/.claude/
    
    print_success "Claude configuration updated"
else
    print_warning "Claude configuration not found"
fi

# Update pip packages
print_step "Updating Python packages..."
pip3 install --upgrade pip
pip3 list --outdated --format=freeze | grep -v '^\-e' | cut -d = -f 1 | xargs -n1 pip3 install -U 2>/dev/null || true
print_success "Python packages updated"

# Update npm packages
print_step "Updating global npm packages..."
npm update -g
print_success "npm packages updated"

# Restart services
print_step "Restarting services..."
brew services restart yabai
brew services restart skhd
brew services restart sketchybar
print_success "Services restarted"

print_success "Update complete!"
echo ""
echo "You may need to restart your terminal for some changes to take effect."