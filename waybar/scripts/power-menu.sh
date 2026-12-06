#!/usr/bin/env bash
# Small rofi power menu for the left dock.
set -u

choice=$(printf '%s\n' "Lock" "Logout" "Suspend" "Reboot" "Shutdown" \
    | rofi -dmenu -i -p "Power" -theme "$HOME/.config/rofi/arch-power.rasi")

[ -z "${choice:-}" ] && exit 0

case "$choice" in
    Lock)     "$HOME/.config/hypr/scripts/LockScreen.sh" ;;
    Logout)   hyprctl dispatch exit 0 ;;
    Suspend)  systemctl suspend ;;
    Reboot)   systemctl reboot ;;
    Shutdown) systemctl poweroff ;;
esac
