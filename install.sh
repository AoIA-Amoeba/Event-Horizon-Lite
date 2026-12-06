#!/usr/bin/env bash
# Event Horizon Lite installer.
# Copies the config directories into $XDG_CONFIG_HOME (default ~/.config),
# backing up any existing ones first.
#
# Usage:
#   ./install.sh          # copy configs only
#   ./install.sh --deps   # copy configs and install Arch packages with pacman
set -euo pipefail

SRC="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
TS="$(date +%Y%m%d-%H%M%S)"

install_dir() {
    local name="$1"
    if [ -e "$CONFIG/$name" ]; then
        mv "$CONFIG/$name" "$CONFIG/$name.bak-lite-$TS"
        printf 'backed up  %s -> %s.bak-lite-%s\n' "$name" "$name" "$TS"
    fi
    cp -a "$SRC/$name" "$CONFIG/$name"
    printf 'installed %s\n' "$name"
}

mkdir -p "$CONFIG"

for dir in hypr waybar kitty rofi wlogout dunst; do
    install_dir "$dir"
done

chmod +x "$CONFIG/hypr/scripts/"*.sh "$CONFIG/waybar/scripts/"*.sh 2>/dev/null || true

if [ "${1:-}" = "--deps" ]; then
    if command -v pacman >/dev/null 2>&1; then
        sudo pacman -S --needed --noconfirm \
            hyprland hyprlock hypridle waybar kitty rofi wlogout dunst \
            cliphist wl-clipboard grim slurp satty tesseract \
            brightnessctl pamixer playerctl networkmanager upower \
            polkit-kde-agent swww
    else
        printf 'pacman not found; install dependencies manually.\n' >&2
    fi
fi

cat <<'EOF'

Installed. Next:
  1. Log out and back in (Hyprland reads the config at startup).
  2. Edit ~/.config/hypr/monitors.lua for your displays.
  3. Optional extras:
       rofimoji  -> emoji picker on SUPER + .
       tesseract -> OCR on SUPER + SHIFT + O
       nautilus  -> file manager on SUPER + E
  4. Wallpaper: swww, awww or hyprpaper (WallpaperInit.sh picks one).

Re-running this script backs up the previous config dirs first.
EOF
