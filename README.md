# Event Horizon Lite

A minimal, low-spec edition of [Event Horizon](https://github.com/AoIA-Amoeba/Event-Horizon):
Hyprland + Waybar + Rofi, with no Quickshell island and no heavy assets.

Built for Arch Linux and **Hyprland 0.57+**, which uses the Lua config format
(`hyprland.lua`). If you are on an older Hyprland, use the full Event Horizon
repo instead.

## What you get

- Hyprland Lua config with sane gaps, blur, shadows and animations
- Waybar bar: workspaces, clock, network, volume, brightness, battery, tray
- Rofi launcher and clipboard picker
- Kitty terminal theme, Dunst notifications, Wlogout power menu
- Media-aware idle lock, battery guard, OCR, emoji picker
- Native scratchpads (no pyprland): `term`, `btop`, `music`
- Single 1366×768 gradient wallpaper, so the whole repo stays tiny

## Install

```bash
git clone https://github.com/AoIA-Amoeba/Event-Horizon-Lite.git
cd Event-Horizon-Lite
./install.sh          # copy configs, back up existing ones
# or
./install.sh --deps   # also install Arch packages with pacman
```

Log out and back in afterwards. Edit `~/.config/hypr/monitors.lua` for your
screen layout.

### Dependencies

Core: `hyprland hyprlock hypridle waybar kitty rofi wlogout dunst cliphist
wl-clipboard grim slurp satty brightnessctl pamixer playerctl networkmanager
upower polkit-kde-agent`

Optional: `tesseract` (OCR), `rofimoji` (emoji), `nautilus` (files),
`swww` / `awww` / `hyprpaper` (wallpaper).

## Keybindings

| Keys | Action |
|---|---|
| `SUPER + Q` | terminal |
| `SUPER + V` / `SUPER + S` | editor (nvim) |
| `SUPER + E` | file manager |
| `SUPER + SPACE` / `SUPER + A` | rofi launcher |
| `SUPER + C` | close window |
| `SUPER + W` | toggle floating |
| `SUPER + F` | fullscreen |
| `SUPER + L` | **lock screen** |
| `SUPER + ALT + L` | focus right |
| `SUPER + H/J/K/L` | focus left/down/up/right |
| `SUPER + SHIFT + H/J/K/L` | move window |
| `SUPER + CTRL + H/J/K/L` | resize window |
| `SUPER + 1..0` | switch workspace |
| `SUPER + SHIFT + 1..0` | move window to workspace |
| `SUPER + grave` | terminal scratchpad |
| `SUPER + SHIFT + grave` | btop scratchpad |
| `SUPER + ALT + M` | music scratchpad |
| `SUPER + SHIFT + V` | clipboard history |
| `Print` / `SHIFT + Print` | screenshot (copy / annotate) |
| `CTRL + Print` / `ALT + Print` | save screenshot |
| `SUPER + SHIFT + O` | OCR region to clipboard |
| `SUPER + .` | emoji picker (needs rofimoji) |
| `SUPER + ESCAPE` | wlogout |

## Structure

```
hypr/       Hyprland Lua config, hyprlock, hypridle, scripts
waybar/     bar config, style, helper scripts
kitty/      terminal config and static theme
rofi/       launcher theme
wlogout/    power-menu layout and style
dunst/      notification daemon config
```

## Notes

- This is the **Lite** edition: Waybar only. The full Event Horizon repo has
  the Quickshell island (launcher, media, Wi-Fi, system monitor, settings app).
- There is no pyprland dependency. Scratchpads are plain Hyprland special
  workspaces defined in `hypr/rice.lua`.
- `install.sh` backs up existing config directories before copying, so it is
  safe to try, but re-running it replaces your edits with the repo versions.

## License

MIT — see [LICENSE](LICENSE).
