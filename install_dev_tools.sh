#!/usr/bin/env bash

set -e

echo "🚀 Starting Developer-First Linux Dotfiles Setup..."

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# 1. Check for required dependencies
MISSING_DEPS=0
for dep in stow nvim tmux npm git; do
    if ! command_exists "$dep"; then
        echo "❌ Error: Required dependency '$dep' is not installed."
        MISSING_DEPS=1
    else
        echo "✅ Found dependency: $dep"
    fi
done

if [ $MISSING_DEPS -eq 1 ]; then
    echo ""
    echo "Please install the missing dependencies and run this script again."
    exit 1
fi

echo ""
echo "📦 All dependencies met. Proceeding with installation..."

# 2. Ensure target config directory exists
# (Some tools expect ~/.config to exist before symlinking into it)
mkdir -p "$HOME/.config"

# 3. Stow the targeted developer tools
echo "🔗 Symlinking Neovim, Tmux, and Opencode configurations via stow..."

# The repository is structured to be stowed directly into the home directory.
stow -t "$HOME" nvim tmux opencode

echo ""
echo "🎉 Setup complete! Welcome to your new developer environment."
echo "👉 Open 'tmux' and hit 'Prefix (Ctrl+A) + I' to install Tmux plugins."
echo "👉 Open 'nvim' to let LazyVim bootstrap and install plugins."
echo ""
echo "🐧 Note: As requested, macOS-specific tools were removed."
echo "Check the README.md for excellent Linux alternatives like Hyprland, Keyd, and Waybar!"
