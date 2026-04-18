#!/bin/bash
set -e

echo "=== Mocha Dream Dotfiles Installer ==="
echo "Sway 1.12 + Catppuccin Mocha + Ironbar + foot"
echo ""

# Symlink configs
configs=(
    "sway:sway"
    "foot:foot"
    "ironbar:ironbar"
    "wofi:wofi"
    "waybar:waybar"
    "swaylock:swaylock"
    "swaync:swaync"
    "fontconfig:fontconfig"
    "gtk-3.0:gtk-3.0"
    "gtk-4.0:gtk-4.0"
    "xdg-desktop-portal:xdg-desktop-portal"
)

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for entry in "${configs[@]}"; do
    src="${entry%%:*}"
    dst="${entry##*:}"
    target="$HOME/.config/$dst"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
        echo "  Backing up existing $dst → ${dst}.bak"
        mv "$target" "${target}.bak"
    fi

    echo "  Linking $dst"
    ln -sfn "$DOTFILES/$src" "$target"
done

# Electron flags
for f in electron-flags.conf code-oss-flags.conf signal-desktop-flags.conf Signal.conf; do
    cp "$DOTFILES/electron/$f" "$HOME/.config/$f"
done
echo "  Copied electron flags"

# ZSH
if [ -f "$DOTFILES/.zshrc" ]; then
    echo "  NOTE: .zshrc not auto-linked (too personal). Diff:"
    echo "  diff ~/.zshrc $DOTFILES/.zshrc"
fi

echo ""
echo "=== Done! Reload sway or reboot. ==="
