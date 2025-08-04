#!/bin/bash

# Backup current configuration files
# Run this before setting up a new system to preserve your current configs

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

# Create backup directory with timestamp
BACKUP_DIR="$HOME/github/config-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

print_step "Backing up configuration files to $BACKUP_DIR..."

# Backup dotfiles
print_step "Backing up dotfiles..."
cp ~/.zshrc "$BACKUP_DIR/" 2>/dev/null || true
cp ~/.zprofile "$BACKUP_DIR/" 2>/dev/null || true
cp ~/.p10k.zsh "$BACKUP_DIR/" 2>/dev/null || true
cp ~/.tmux.conf "$BACKUP_DIR/" 2>/dev/null || true
cp ~/.gitconfig "$BACKUP_DIR/" 2>/dev/null || true
cp ~/.skhdrc "$BACKUP_DIR/" 2>/dev/null || true
cp ~/.profile "$BACKUP_DIR/" 2>/dev/null || true
cp ~/.viminfo "$BACKUP_DIR/" 2>/dev/null || true
cp ~/.openai-cli.yaml "$BACKUP_DIR/" 2>/dev/null || true

# Backup .config directories
print_step "Backing up config directories..."
mkdir -p "$BACKUP_DIR/.config"
cp -r ~/.config/nvim "$BACKUP_DIR/.config/" 2>/dev/null || true
cp -r ~/.config/sketchybar "$BACKUP_DIR/.config/" 2>/dev/null || true
cp -r ~/.config/yabai "$BACKUP_DIR/.config/" 2>/dev/null || true
cp -r ~/.config/fish "$BACKUP_DIR/.config/" 2>/dev/null || true

# Backup Claude configuration
print_step "Backing up Claude configuration..."
mkdir -p "$BACKUP_DIR/.claude"
cp ~/.claude.json "$BACKUP_DIR/" 2>/dev/null || true
cp -r ~/.claude/agents "$BACKUP_DIR/.claude/" 2>/dev/null || true
cp ~/.claude/settings.json "$BACKUP_DIR/.claude/" 2>/dev/null || true

# Create restore script
cat > "$BACKUP_DIR/restore.sh" << 'EOF'
#!/bin/bash
# Restore configuration from this backup

BACKUP_DIR="$(dirname "$0")"

echo "Restoring configuration from backup..."

# Restore dotfiles
cp "$BACKUP_DIR"/.* ~/ 2>/dev/null || true

# Restore config directories
cp -r "$BACKUP_DIR/.config"/* ~/.config/ 2>/dev/null || true

# Restore Claude configuration
cp -r "$BACKUP_DIR/.claude"/* ~/.claude/ 2>/dev/null || true

echo "Restoration complete!"
EOF

chmod +x "$BACKUP_DIR/restore.sh"

print_success "Backup complete at: $BACKUP_DIR"
echo "To restore this backup later, run: $BACKUP_DIR/restore.sh"