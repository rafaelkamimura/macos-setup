#!/bin/bash

# macOS Environment Setup Script
# This script automates the installation and configuration of a complete development environment

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Functions
print_step() {
    echo -e "${BLUE}==>${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    print_error "This script is designed for macOS only!"
    exit 1
fi

print_step "Starting macOS development environment setup..."

# 1. Install Homebrew if not installed
if ! command -v brew &> /dev/null; then
    print_step "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH for Apple Silicon Macs
    if [[ -f "/opt/homebrew/bin/brew" ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
    print_success "Homebrew installed"
else
    print_success "Homebrew already installed"
fi

# 2. Update Homebrew
print_step "Updating Homebrew..."
brew update

# 3. Install essential tools via Homebrew
print_step "Installing essential tools..."

BREW_PACKAGES=(
    "git"
    "gh"                    # GitHub CLI
    "neovim"               # Neovim editor
    "tmux"                 # Terminal multiplexer
    "ripgrep"              # Fast grep alternative
    "fd"                   # Fast find alternative
    "fzf"                  # Fuzzy finder
    "zsh"                  # Z shell
    "starship"             # Cross-shell prompt (alternative to p10k)
    "wget"                 # Download tool
    "curl"                 # Transfer tool
    "jq"                   # JSON processor
    "tree"                 # Directory tree viewer
    "htop"                 # Process viewer
    "node"                 # Node.js
    "python@3.12"          # Python
    "go"                   # Go language
    "rust"                 # Rust language
)

BREW_CASK_PACKAGES=(
    "ghostty"              # Terminal emulator
    "visual-studio-code"   # VS Code
    "discord"              # Discord
    "spotify"              # Spotify
    "google-chrome"        # Chrome browser
    "claude"               # Claude desktop app
    "docker"               # Docker
)

# Install command-line tools
for package in "${BREW_PACKAGES[@]}"; do
    if brew list "$package" &>/dev/null; then
        print_success "$package already installed"
    else
        print_step "Installing $package..."
        brew install "$package"
    fi
done

# Install GUI applications
for package in "${BREW_CASK_PACKAGES[@]}"; do
    if brew list --cask "$package" &>/dev/null; then
        print_success "$package already installed"
    else
        print_step "Installing $package..."
        brew install --cask "$package" || print_warning "Failed to install $package"
    fi
done

# 4. Install window management tools
print_step "Installing window management tools..."

# Install yabai (window manager)
if ! command -v yabai &> /dev/null; then
    brew install koekeishiya/formulae/yabai
    print_success "yabai installed"
else
    print_success "yabai already installed"
fi

# Install skhd (hotkey daemon)
if ! command -v skhd &> /dev/null; then
    brew install koekeishiya/formulae/skhd
    print_success "skhd installed"
else
    print_success "skhd already installed"
fi

# Install sketchybar
if ! command -v sketchybar &> /dev/null; then
    brew tap FelixKratz/formulae
    brew install sketchybar
    print_success "sketchybar installed"
else
    print_success "sketchybar already installed"
fi

# 5. Install fonts
print_step "Installing Nerd Fonts..."
brew tap homebrew/cask-fonts
brew install --cask font-meslo-lg-nerd-font || print_warning "Font might already be installed"

# 6. Create necessary directories
print_step "Creating directory structure..."
mkdir -p ~/github
mkdir -p ~/.config

# 7. Clone and setup dotfiles
print_step "Setting up dotfiles..."
if [[ ! -d "$HOME/github/dotfiles" ]]; then
    git clone https://github.com/rafaelkamimura/dotfiles.git ~/github/dotfiles
    
    # Create symbolic links
    print_step "Creating symbolic links for dotfiles..."
    ln -sf ~/github/dotfiles/.zshrc ~/.zshrc
    ln -sf ~/github/dotfiles/.zprofile ~/.zprofile
    ln -sf ~/github/dotfiles/.p10k.zsh ~/.p10k.zsh
    ln -sf ~/github/dotfiles/.tmux.conf ~/.tmux.conf
    ln -sf ~/github/dotfiles/.gitconfig ~/.gitconfig
    ln -sf ~/github/dotfiles/.skhdrc ~/.skhdrc
    
    # Link config directories
    ln -sf ~/github/dotfiles/.config/sketchybar ~/.config/sketchybar
    ln -sf ~/github/dotfiles/.config/yabai ~/.config/yabai
    ln -sf ~/github/dotfiles/.config/fish ~/.config/fish
    
    print_success "Dotfiles configured"
else
    print_warning "Dotfiles already exist"
fi

# 8. Setup Neovim configuration
print_step "Setting up Neovim configuration..."
if [[ ! -d "$HOME/.config/nvim" ]]; then
    git clone https://github.com/rafaelkamimura/nvim-config.git ~/.config/nvim
    print_success "Neovim configuration installed"
else
    print_warning "Neovim configuration already exists"
fi

# 9. Setup Claude configuration
print_step "Setting up Claude configuration..."
if [[ ! -d "$HOME/github/claude-config" ]]; then
    git clone https://github.com/rafaelkamimura/claude-config.git ~/github/claude-config
    
    # Copy Claude configuration files
    cp ~/github/claude-config/.claude.json ~/.claude.json
    cp ~/github/claude-config/settings.json ~/.claude/settings.json
    cp -r ~/github/claude-config/agents ~/.claude/
    
    print_success "Claude configuration installed"
else
    print_warning "Claude configuration already exists"
fi

# 10. Install Powerlevel10k theme
print_step "Installing Powerlevel10k theme..."
if [[ ! -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k" ]]; then
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
    print_success "Powerlevel10k installed"
else
    print_success "Powerlevel10k already installed"
fi

# 11. Setup Python environment
print_step "Setting up Python environment..."
pip3 install --upgrade pip
pip3 install virtualenv pipx

# 12. Start services
print_step "Starting services..."

# Start yabai
print_step "Starting yabai..."
yabai --start-service
skhd --start-service
brew services start sketchybar

print_success "Services started"

# 13. Set shell to zsh if not already
if [[ "$SHELL" != "/bin/zsh" ]] && [[ "$SHELL" != "/usr/local/bin/zsh" ]]; then
    print_step "Changing default shell to zsh..."
    chsh -s $(which zsh)
    print_success "Default shell changed to zsh"
fi

# 14. macOS System Preferences
print_step "Configuring macOS preferences..."

# Show hidden files in Finder
defaults write com.apple.finder AppleShowAllFiles -bool true

# Show path bar in Finder
defaults write com.apple.finder ShowPathbar -bool true

# Show status bar in Finder
defaults write com.apple.finder ShowStatusBar -bool true

# Enable key repeat
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# Set fast key repeat rate
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# Disable "natural" scrolling
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false

# Kill affected apps
killall Finder

print_success "macOS preferences configured"

# 15. Final message
echo ""
print_success "🎉 Setup complete!"
echo ""
echo "Next steps:"
echo "1. Restart your terminal or run: source ~/.zshrc"
echo "2. Open Neovim and let it install plugins"
echo "3. Configure yabai SIP exceptions (see: https://github.com/koekeishiya/yabai/wiki/Disabling-System-Integrity-Protection)"
echo "4. Set up any API keys or credentials in a .env file"
echo "5. Customize any configurations to your preference"
echo ""
print_warning "Note: Some changes require a logout/restart to take effect"