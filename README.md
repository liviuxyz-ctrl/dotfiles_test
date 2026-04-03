# 🚀 Developer First Linux Dotfiles

Welcome to your personalized, developer-first dotfiles setup! This repository is focused specifically on providing an excellent, high-productivity terminal environment on Linux by configuring the "Holy Trinity" of terminal development: **Neovim**, **Tmux**, and **Opencode**.

## 📦 What's Included?

By adopting this configuration, you are getting deeply customized setups for three incredible tools. Here is exactly what these configurations do:

### 1. Neovim (`nvim/`)
This is a robust, plugin-rich configuration built around [LazyVim](https://github.com/LazyVim/LazyVim). It comes pre-loaded with developer essentials:
- **Core Editor Features:** Harpoon2 for fast file navigation, mini-files for file management, and mini-surround for fast text manipulation.
- **Language Support (LSP, Syntax, Formatting):** Out-of-the-box configuration for Go, JSON, Markdown, Terraform, TypeScript, YAML, Docker, and Helm.
- **Debugging:** `nvim-dap` (Debug Adapter Protocol) is included for interactive debugging right inside the editor.

### 2. Tmux (`tmux/`)
A fully customized terminal multiplexer environment that makes window and session management a breeze.
- **Visuals:** Uses a gorgeous Catppuccin theme customized to show sessions, zoomed windows, and active directories.
- **Keybindings:**
  - Prefix key mapped to `Ctrl+A`.
  - Vim motions (`h, j, k, l`) for pane navigation.
  - `Ctrl+C` for new windows, `|`, `s`, `v` for splits.
- **Plugins:**
  - `tmux-sessionx` & `tmux-floax`: For managing and searching sessions dynamically and opening floating terminal windows.
  - `tmux-resurrect` & `tmux-continuum`: Auto-saves and restores your tmux sessions even if your machine reboots.
  - `tmux-fzf` & `tmux-fzf-url`: Quickly fuzzy-find and open URLs directly from your terminal text.
  - `tmux-yank`: Easy copying to the system clipboard.

### 3. Opencode (`opencode/`)
Your AI coding agent integration, customized for terminal workflows.
- **Default Model:** Configured to use `opencode/kimi-k2.5`.
- **TUI Keybindings:**
  - Leader key is set to `Ctrl+O`.
  - `Ctrl+O, e`: Opens the prompt in your editor (Neovim).
  - Vim-like and modern shortcuts for jumping between sessions, editing prompts, managing agents, and copying messages.

## 🛠️ Installation

### Option 1: The Dev Tools Script (Recommended)
Because this setup is meant for developers starting "from zero," we have provided an installation script that verifies you have the necessary dependencies and symlinks the configs correctly.

#### Prerequisites
Make sure you have installed these on your Linux machine (e.g., via `pacman`, `apt`, or `nix`):
- `neovim` (0.9+)
- `tmux`
- `stow`
- `npm` / `node` (needed for opencode and some language servers)
- `git`

#### Running the Setup
Simply execute the included installer script from the root of this repository:

```bash
chmod +x install_dev_tools.sh
./install_dev_tools.sh
```

This script will use `stow` to link `nvim/`, `tmux/`, and `opencode/` into your `~/.config/` directory.

### Option 2: The Original Stow Method
If you just want to symlink everything right now without the safety checks or if you have added more tools back into the repository, you can simply run:

```bash
stow .
```

## 🐧 Linux Alternatives for macOS Tools

This repository originally contained configurations for several macOS-exclusive tools. Since you are running a developer-first Linux environment, those have been stripped out. However, if you are looking to replicate their functionality on Linux, here are the best open-source alternatives:

| Original macOS Tool | Function | Recommended Linux Alternative |
|---------------------|----------|-------------------------------|
| **Aerospace / Yabai** | Tiling Window Manager | **Hyprland** (Wayland), **Sway** (Wayland), or **i3wm** (X11) |
| **Karabiner-Elements** | Advanced Key Remapping | **Keyd**, **Kanata**, or **xmodmap** (X11) |
| **Sketchybar** | Custom Status Bar | **Waybar** (Wayland) or **Polybar** (X11) |
| **Hammerspoon** | Desktop Automation / Scripting | **Sxhkd** (Hotkeys) or window-manager native configs |
| **Nix-Darwin** | macOS System Configuration | **NixOS** or **Home Manager** (Linux Nix) |

Enjoy your new setup!
