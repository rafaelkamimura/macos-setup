# macOS Development Environment Setup

Automated setup scripts for a complete macOS development environment.

## 🚀 Quick Start

```bash
# Clone this repository
git clone https://github.com/rafaelkamimura/macos-setup.git ~/github/macos-setup

# Run the setup script
cd ~/github/macos-setup
./setup.sh
```

## 📋 What Gets Installed

### System Package Managers
- **Homebrew** - macOS package manager

### Command Line Tools
- **Git** - Version control
- **GitHub CLI** - GitHub from the terminal
- **Neovim** - Modern vim-based editor
- **tmux** - Terminal multiplexer
- **ripgrep** - Fast searching
- **fd** - Fast file finding
- **fzf** - Fuzzy finder
- **zsh** - Z shell
- **starship** - Cross-shell prompt

### Programming Languages
- **Node.js** - JavaScript runtime
- **Python 3.12** - Python programming
- **Go** - Go programming language
- **Rust** - Rust programming language

### GUI Applications
- **Ghostty** - Modern terminal emulator
- **Visual Studio Code** - Code editor
- **Discord** - Communication
- **Spotify** - Music streaming
- **Google Chrome** - Web browser
- **Claude** - AI assistant
- **Docker** - Containerization

### Window Management
- **yabai** - Tiling window manager
- **skhd** - Hotkey daemon
- **sketchybar** - Custom status bar

### Fonts
- **MesloLG Nerd Font** - Terminal font with icons

### Configuration Files
All dotfiles from:
- [dotfiles](https://github.com/rafaelkamimura/dotfiles)
- [nvim-config](https://github.com/rafaelkamimura/nvim-config)
- [claude-config](https://github.com/rafaelkamimura/claude-config)

## 🛠 Scripts

### `setup.sh`
Main installation script that:
1. Installs Homebrew (if needed)
2. Installs all packages and applications
3. Clones and links configuration files
4. Configures macOS system preferences
5. Starts necessary services

### `backup.sh`
Creates a timestamped backup of your current configuration:
```bash
./backup.sh
```

### `update.sh`
Updates all installed packages and configurations:
```bash
./update.sh
```

## 📝 Post-Installation Steps

1. **Restart Terminal** or run `source ~/.zshrc`

2. **Configure yabai** (requires disabling SIP partially):
   - Follow the [official guide](https://github.com/koekeishiya/yabai/wiki/Disabling-System-Integrity-Protection)

3. **Set up API Keys** and credentials:
   - Create `.env` files as needed
   - Configure Claude API keys
   - Set up GitHub authentication

4. **Open Neovim** and let it install plugins:
   ```bash
   nvim
   ```

5. **Customize** any configurations to your preference

## 🔧 Manual Configuration

Some settings require manual configuration:

- **System Preferences** → **Security & Privacy** → Allow yabai and skhd
- **Mission Control** → Disable "Automatically rearrange Spaces"
- **Accessibility** → Enable permissions for window management tools

## 🆘 Troubleshooting

### Homebrew Installation Issues
If Homebrew fails to install, try:
```bash
xcode-select --install
```

### Permission Issues
Grant necessary permissions in System Preferences → Security & Privacy

### Service Start Failures
```bash
# Restart services manually
brew services restart yabai
brew services restart skhd
brew services restart sketchybar
```

## 📦 Updating

To update your environment:
```bash
cd ~/github/macos-setup
git pull
./update.sh
```

## 🔄 Backup and Restore

### Create a Backup
```bash
./backup.sh
```

### Restore from Backup
```bash
~/github/config-backup-[timestamp]/restore.sh
```

## 📄 License

MIT License - Feel free to use and modify!