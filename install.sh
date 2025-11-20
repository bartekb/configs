#!/usr/bin/env bash

set -e

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Color output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to create symlink
create_symlink() {
    local source="$1"
    local target="$2"

    # Create parent directory if it doesn't exist
    local target_dir="$(dirname "$target")"
    if [[ ! -d "$target_dir" ]]; then
        echo -e "${YELLOW}Creating directory: $target_dir${NC}"
        mkdir -p "$target_dir"
    fi

    # Check if target already exists
    if [[ -L "$target" ]]; then
        local current_source="$(readlink "$target")"
        if [[ "$current_source" == "$source" ]]; then
            echo -e "${GREEN}${NC} $target already links to $source"
            return 0
        else
            echo -e "${YELLOW}! $target exists but links to $current_source${NC}"
            read -p "Replace it? (y/N) " -n 1 -r
            echo
            if [[ $REPLY =~ ^[Yy]$ ]]; then
                rm "$target"
            else
                echo "Skipping $target"
                return 1
            fi
        fi
    elif [[ -e "$target" ]]; then
        echo -e "${YELLOW}! $target already exists (not a symlink)${NC}"
        read -p "Backup and replace it? (y/N) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            mv "$target" "${target}.backup.$(date +%Y%m%d_%H%M%S)"
            echo "Backed up to ${target}.backup.$(date +%Y%m%d_%H%M%S)"
        else
            echo "Skipping $target"
            return 1
        fi
    fi

    # Create the symlink
    ln -s "$source" "$target"
    echo -e "${GREEN}${NC} Created symlink: $target -> $source"
}

echo "Installing dotfiles from $SCRIPT_DIR"
echo

# Alacritty
create_symlink "$SCRIPT_DIR/alacritty" "$HOME/.config/alacritty"

# Neovim
create_symlink "$SCRIPT_DIR/nvim" "$HOME/.config/nvim"

# Tmux
create_symlink "$SCRIPT_DIR/tmux.conf" "$HOME/.tmux.conf"

echo
echo -e "${GREEN}Installation complete!${NC}"
