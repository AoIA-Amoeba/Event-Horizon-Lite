#!/usr/bin/env bash
# Set the login wallpaper. Tries swww, awww, then hyprpaper.
set -u

WALLPAPER="${WALLPAPER:-$HOME/.config/hypr/assets/backgrounds/lite.png}"
[ -f "$WALLPAPER" ] || exit 0

if command -v swww >/dev/null 2>&1; then
    pgrep -x swww-daemon >/dev/null 2>&1 || setsid -f swww-daemon >/dev/null 2>&1
    sleep 0.6
    swww img "$WALLPAPER" --transition-type outer --transition-duration 0.8 >/dev/null 2>&1
elif command -v awww >/dev/null 2>&1; then
    pgrep -x awww-daemon >/dev/null 2>&1 || setsid -f awww-daemon >/dev/null 2>&1
    sleep 0.6
    awww img "$WALLPAPER" >/dev/null 2>&1
elif command -v hyprpaper >/dev/null 2>&1; then
    pgrep -x hyprpaper >/dev/null 2>&1 || setsid -f hyprpaper >/dev/null 2>&1
    sleep 0.6
    hyprctl hyprpaper wallpaper ",$WALLPAPER" >/dev/null 2>&1
fi
