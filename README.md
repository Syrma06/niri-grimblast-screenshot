# Niri Grimblast Screenshot

A drop-in solution to add Windows-like screenshot functionality (Win+Shift+S) to [Niri](https://github.com/YaLTeR/niri), using [grimblast](https://github.com/misterio77/grimblast) via a safe subshell.

## The Problem

Niri's `spawn` command doesn't expand date variables like `%Y-%m-%d` natively, and `grimblast` is designed exclusively for Hyprland (it checks for `HYPRLAND_INSTANCE_SIGNATURE`). This script provides a working screenshot tool for Niri users.

## Requirements

- `grimblast-git` (AUR)
- `slurp`
- `wl-copy` (from wl-clipboard)
- `notify-send` (from libnotify)

Install all at once:
```bash
paru -S grimblast-git slurp wl-clipboard libnotify
```

## Installation

### 1. Add to Keybinds

Add this to your `~/.config/niri/cfg/keybinds.kdl` inside the `binds {}` block:

```kdl
// ─── Screenshots ───
Print               { spawn "sh" "-c" "grimblast --notify copysave area '/home/syr/Imágenes/Capturas de Pantalla/Captura_%Y-%m-%d_%H-%M-%S.png'"; }
Mod+Shift+S         { spawn "sh" "-c" "grimblast --notify copysave area '/home/syr/Imágenes/Capturas de Pantalla/Captura_%Y-%m-%d_%H-%M-%S.png'"; }
```

> **Note:** Update the path `/home/syr/Imágenes/Capturas de Pantalla/` to your preferred directory.

### 2. Create Screenshot Directory

```bash
mkdir -p ~/Imágenes/Capturas
```

### 3. Restart Niri

Reload your Niri configuration or log out/in for changes to take effect.

## Usage

| Shortcut | Action |
|----------|--------|
| `Print` | Capture selected area, save to file, copy to clipboard |
| `Mod+Shift+S` | Same as above |

A notification will confirm when the screenshot is saved and copied.

## Why This Works

The `sh -c` subshell ensures that:
1. Date format specifiers (`%Y-%m-%d_%H-%M-%S`) are expanded by the shell
2. Special characters and spaces in the path are handled correctly
3. The `grimblast` tool runs outside of Niri's IPC, avoiding Hyprland-specific environment checks

## Credits

- [grimblast](https://github.com/misterio77/grimblast) by Misterio
- [Niri](https://github.com/YaLTeR/niri) by YaLTeR