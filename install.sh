#!/usr/bin/env bash
set -e

SCREENSHOT_DIR="$HOME/Imágenes/Capturas de Pantalla"

echo "=== Niri Grimblast Screenshot Installer ==="
echo

read -p "Screenshot directory [$SCREENSHOT_DIR]: " user_dir
SCREENSHOT_DIR="${user_dir:-$SCREENSHOT_DIR}"

echo
echo "Installing to: $SCREENSHOT_DIR"

mkdir -p "$SCREENSHOT_DIR"

KEYBIND_BLOCK='
    // ─── Screenshots (grimblast) ───
    Print               { spawn "sh" "-c" "grimblast --notify copysave area '"'"'$SCREENSHOT_DIR/Captura_%Y-%m-%d_%H-%M-%S.png'"'"'"; }
    Mod+Shift+S         { spawn "sh" "-c" "grimblast --notify copysave area '"'"'$SCREENSHOT_DIR/Captura_%Y-%m-%d_%H-%M-%S.png'"'"'"; }
'

KEYBINDS_FILE="$HOME/.config/niri/cfg/keybinds.kdl"

if ! grep -q "Screenshots (grimblast)" "$KEYBINDS_FILE" 2>/dev/null; then
    echo
    echo "The following will be added to $KEYBINDS_FILE:"
    echo "$KEYBIND_BLOCK"
    read -p "Continue? [y/N] " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "$KEYBIND_BLOCK" >> "$KEYBINDS_FILE"
        echo "Keybinds added! Restart Niri to apply changes."
    fi
else
    echo "Screenshot keybinds already exist in config."
fi

echo
echo "Done! Make sure you have grimblast, slurp, wl-copy, and notify-send installed."