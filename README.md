<h1 align="center">⚡ HyprRice</h1>
<p align="center">
  <b>Three Polished Hyprland Rices — Unified Switcher — 100% Lua Native</b>
</p>
<p align="center">
  <img src="https://img.shields.io/badge/Hyprland-v0.55+-blue?style=flat-square&logo=wayland" />
  <img src="https://img.shields.io/badge/Shell-Quickshell_Qt6-green?style=flat-square" />
  <img src="https://img.shields.io/badge/Config-Native_Lua-purple?style=flat-square&logo=lua" />
  <img src="https://img.shields.io/badge/GPU-AMD_iGPU-red?style=flat-square&logo=amd" />
  <img src="https://img.shields.io/badge/License-MIT-yellow?style=flat-square" />
</p>

---

## 🎨 Three Distinct Rices

| Rice | Codename | Aesthetic | Preview |
|------|----------|-----------|---------|
| `rice1` | **Void** | Dark minimalist cyberpunk — deep blacks, electric cyan, neon magenta | *Screenshots coming soon* |
| `rice2` | **Forest** | Warm organic nature — deep greens, earthy browns, soft amber | *Screenshots coming soon* |
| `rice3` | **Arctic** | Frosted glass nordic — ice blue, lavender, silver-white | *Screenshots coming soon* |

## 🖥️ Target Hardware

- **Distribution**: Arch Linux
- **Compositor**: Hyprland v0.55+ (native Lua engine)
- **Display**: Wayland (XWayland enabled for fallback)
- **GPU**: AMD iGPU (`amdgpu` / Mesa / RADV)
- **Monitor**: `HDMI-A-1` @ `1920x1080@60Hz` (scale 1.0)

## 📦 Dependencies

### Core
```
hyprland kitty rofi-wayland dunst swww grim slurp wl-clipboard
pipewire wireplumber cava fastfetch hypridle hyprlock
xdg-desktop-portal-hyprland polkit-kde-agent
```

### Qt6 / Quickshell
```
qt6-base qt6-declarative qt6-wayland quickshell-git (AUR)
```

### Theming, Icons & Cursors
```
qt6ct papirus-icon-theme gnome-themes-extra bibata-cursor-theme (AUR)
```

### Fonts
```
ttf-jetbrains-mono-nerd ttf-font-awesome noto-fonts-emoji
```

## 🚀 Installation

```bash
git clone https://github.com/yourusername/hyprrice.git ~/rice
cd ~/rice
chmod +x install.sh switch.sh
./install.sh        # Install all dependencies
./switch.sh rice1   # Activate a rice (rice1, rice2, or rice3)
```

## 🔄 Switching Rices

```bash
./switch.sh rice1   # Activate Void (cyberpunk)
./switch.sh rice2   # Activate Forest (nature)
./switch.sh rice3   # Activate Arctic (nordic)
```

The switcher symlinks all configs, reloads Hyprland, restarts the shell and notification daemon, and transitions wallpapers seamlessly.

## ⌨️ Keybindings

| Keybind | Action |
|---------|--------|
| `SUPER + Q` | Launch terminal (kitty) |
| `SUPER + C` | Close active window |
| `SUPER + D` | Application launcher (Quickshell native) |
| `SUPER + SHIFT + E` | Exit Hyprland |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + V` | Toggle floating |
| `SUPER + P` | Toggle pseudo-tiling |
| `SUPER + T` | Toggle split direction |
| `SUPER + H/J/K/L` | Move focus (left/down/up/right) |
| `SUPER + SHIFT + H/J/K/L` | Move window (left/down/up/right) |
| `SUPER + 1-9` | Switch to workspace 1-9 |
| `SUPER + SHIFT + 1-9` | Move window to workspace 1-9 |
| `SUPER + Mouse Scroll` | Cycle workspaces |
| `SUPER + LMB Drag` | Move window |
| `SUPER + RMB Drag` | Resize window |
| `Print` | Screenshot (select area) |
| `SUPER + Print` | Screenshot (fullscreen) |
| `XF86AudioRaiseVolume` | Volume up |
| `XF86AudioLowerVolume` | Volume down |
| `XF86AudioMute` | Toggle mute |
| `XF86MonBrightnessUp` | Brightness up |
| `XF86MonBrightnessDown` | Brightness down |

## 📁 Structure

```
rice/
├── install.sh                    # Arch Linux package installer
├── switch.sh                     # Unified rice switcher
├── shared/
│   ├── hypr/hyprland.lua         # Main Lua entrypoint
│   └── scripts/                  # Shared utility scripts
├── rice1/ (void)
│   ├── hypr/modules/             # Hyprland Lua modules
│   ├── hypr/hyprlock.conf        # Lock screen styling
│   ├── hypr/hypridle.conf        # Idle daemon rules
│   ├── quickshell/               # Qt6/QML desktop shell
│   ├── kitty/                    # Terminal config
│   ├── cava/                     # Audio visualizer
│   ├── dunst/                    # Notifications
│   ├── rofi/                     # Launcher
│   ├── fastfetch/                # System info
│   ├── gtk-3.0/ & gtk-4.0/       # GTK styling (CSS overrides & settings.ini)
│   └── qt6ct/                    # Qt6 theme integration
├── rice2/ (forest)               # Same structure
└── rice3/ (arctic)               # Same structure
```

## 🧰 Dev environment

Zsh, Starship, Neovim, tmux, Git and Podman are shared by all three rices (`shared/dev/`). `switch.sh` backs up existing files to `~/.config-backups/` before linking.

## 📝 License

MIT License — see [LICENSE](LICENSE).

## 🙏 Credits

- [Hyprland](https://hyprland.org) — The dynamic tiling Wayland compositor
- [Quickshell](https://quickshell.outfoxxed.me) — Qt6/QML desktop shell framework
- [kitty](https://sw.kovidgoyal.net/kitty/) — GPU-accelerated terminal
- [rofi-wayland](https://github.com/lbonn/rofi) — Application launcher
- [cava](https://github.com/karlstav/cava) — Console audio visualizer
- [swww](https://github.com/LGFae/swww) — Animated wallpaper daemon
- [JetBrains Mono Nerd Font](https://www.nerdfonts.com/) — Patched developer font
