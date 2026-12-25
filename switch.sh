#!/usr/bin/env bash
# ============================================================================
# HyprRice — Unified Rice Switcher
# Symlinks the chosen rice's configs into ~/.config/ and reloads everything.
# Usage: ./switch.sh rice1 | rice2 | rice3
# ============================================================================
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
MAGENTA='\033[0;35m'
BOLD='\033[1m'
RESET='\033[0m'

info()  { echo -e "${CYAN}[INFO]${RESET}  $*"; }
ok()    { echo -e "${GREEN}[OK]${RESET}    $*"; }
warn()  { echo -e "${YELLOW}[WARN]${RESET}  $*"; }
error() { echo -e "${RED}[ERR]${RESET}   $*"; exit 1; }

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
RICE_NAME="${1:-}"

# ── Validate argument ─────────────────────────────────────────────────────
if [[ -z "$RICE_NAME" ]]; then
    echo ""
    echo -e "${BOLD}⚡ HyprRice Switcher${RESET}"
    echo ""
    echo -e "  Usage: ${CYAN}./switch.sh ${MAGENTA}<rice>${RESET}"
    echo ""
    echo -e "  Available rices:"
    echo -e "    ${CYAN}rice1${RESET}  — Void (dark cyberpunk)"
    echo -e "    ${CYAN}rice2${RESET}  — Forest (warm nature)"
    echo -e "    ${CYAN}rice3${RESET}  — Arctic (frosted nordic)"
    echo ""
    exit 0
fi

if [[ ! -d "$REPO_DIR/$RICE_NAME" ]]; then
    error "Rice '$RICE_NAME' not found. Use: rice1, rice2, or rice3"
fi

RICE_DIR="$REPO_DIR/$RICE_NAME"
SHARED_DIR="$REPO_DIR/shared"

echo ""
echo -e "${BOLD}⚡ Switching to: ${MAGENTA}$RICE_NAME${RESET}"
echo ""

# ── Helper: safe symlink ──────────────────────────────────────────────────
BACKUP_DIR="$HOME/.config-backups/$(date +%Y%m%d-%H%M%S)"
backup() {   # move anything that is not already our symlink out of the way
    local dest="$1"
    if [[ -L "$dest" && "$(readlink "$dest")" == "$REPO_DIR"/* ]]; then
        rm "$dest"
    elif [[ -e "$dest" || -L "$dest" ]]; then
        local saved="$BACKUP_DIR/${dest#"$HOME"/}"
        mkdir -p "$(dirname "$saved")"
        mv "$dest" "$saved"
        warn "Backed up $dest to $saved"
    fi
}
link_config() {
    backup "$2"
    mkdir -p "$(dirname "$2")"
    ln -s "$1" "$2"
}

# ── Kill running processes ────────────────────────────────────────────────
info "Stopping running services..."
pkill -x quickshell 2>/dev/null || true
pkill -x dunst 2>/dev/null || true
sleep 0.3

# ── Symlink Hyprland config ──────────────────────────────────────────────
info "Linking Hyprland configuration..."
mkdir -p ~/.config/hypr
link_config "$SHARED_DIR/hypr/hyprland.lua" ~/.config/hypr/hyprland.lua
link_config "$SHARED_DIR/hypr/modules" ~/.config/hypr/shared
link_config "$RICE_DIR/hypr/modules" ~/.config/hypr/modules
echo "$RICE_NAME" > ~/.config/hypr/.current_rice
ok "Hyprland config linked."

# ── Symlink Quickshell ───────────────────────────────────────────────────
info "Linking Quickshell shell..."
link_config "$RICE_DIR/quickshell/shell.qml" ~/.config/quickshell/shell.qml
if [[ -d "$RICE_DIR/quickshell/modules" ]]; then
    link_config "$RICE_DIR/quickshell/modules" ~/.config/quickshell/modules
fi
ok "Quickshell config linked."

# ── Symlink kitty ────────────────────────────────────────────────────────
info "Linking kitty terminal..."
link_config "$RICE_DIR/kitty/kitty.conf" ~/.config/kitty/kitty.conf
ok "Kitty config linked."

# ── Symlink cava ─────────────────────────────────────────────────────────
info "Linking cava visualizer..."
link_config "$RICE_DIR/cava/config" ~/.config/cava/config
ok "Cava config linked."

# ── Symlink dunst ────────────────────────────────────────────────────────
info "Linking dunst notifications..."
link_config "$RICE_DIR/dunst/dunstrc" ~/.config/dunst/dunstrc
ok "Dunst config linked."

# ── Symlink rofi ─────────────────────────────────────────────────────────
info "Linking rofi launcher..."
link_config "$RICE_DIR/rofi/config.rasi" ~/.config/rofi/config.rasi
ok "Rofi config linked."

# ── Symlink fastfetch ────────────────────────────────────────────────────
info "Linking fastfetch..."
link_config "$RICE_DIR/fastfetch/config.jsonc" ~/.config/fastfetch/config.jsonc
ok "Fastfetch config linked."

# ── Symlink shared scripts ───────────────────────────────────────────────
info "Linking shared scripts..."
link_config "$SHARED_DIR/scripts" ~/.config/hypr/scripts
ok "Shared scripts linked."

# ── Shared dev environment (same for every rice) ─────────────────────────
link_config "$SHARED_DIR/dev/zshrc" ~/.zshrc
link_config "$SHARED_DIR/dev/zshenv" ~/.zshenv
link_config "$SHARED_DIR/dev/starship.toml" ~/.config/starship.toml
link_config "$SHARED_DIR/dev/ghostty/config" ~/.config/ghostty/config
link_config "$SHARED_DIR/dev/tmux.conf" ~/.tmux.conf
link_config "$SHARED_DIR/dev/nvim" ~/.config/nvim
git config --global --get-all include.path | grep -qxF "$SHARED_DIR/dev/gitconfig" \
    || git config --global --add include.path "$SHARED_DIR/dev/gitconfig"
ok "Dev environment linked."

# ── Symlink GTK3 theme ───────────────────────────────────────────────────
info "Linking GTK3 theme..."
mkdir -p ~/.config/gtk-3.0
link_config "$RICE_DIR/gtk-3.0/settings.ini" ~/.config/gtk-3.0/settings.ini
link_config "$RICE_DIR/gtk-3.0/gtk.css" ~/.config/gtk-3.0/gtk.css
ok "GTK3 theme linked."

# ── Symlink GTK4 theme ───────────────────────────────────────────────────
info "Linking GTK4 theme..."
mkdir -p ~/.config/gtk-4.0
link_config "$RICE_DIR/gtk-4.0/settings.ini" ~/.config/gtk-4.0/settings.ini
link_config "$RICE_DIR/gtk-4.0/gtk.css" ~/.config/gtk-4.0/gtk.css
ok "GTK4 theme linked."

# ── Symlink Qt6 theme ────────────────────────────────────────────────────
info "Linking Qt6 theme..."
mkdir -p ~/.config/qt6ct
link_config "$RICE_DIR/qt6ct/qt6ct.conf" ~/.config/qt6ct/qt6ct.conf
ok "Qt6 theme linked."

# ── Symlink hyprlock / hypridle ──────────────────────────────────────────
info "Linking lock screen & idle config..."
link_config "$RICE_DIR/hypr/hyprlock.conf" ~/.config/hypr/hyprlock.conf
link_config "$RICE_DIR/hypr/hypridle.conf" ~/.config/hypr/hypridle.conf
ok "Lock screen & idle config linked."

# ── Apply GTK settings via gsettings (if available) ──────────────────────
if command -v gsettings &>/dev/null; then
    info "Applying GTK settings via gsettings..."
    # Read cursor and icon theme from GTK3 settings.ini
    CURSOR_THEME=$(grep "gtk-cursor-theme-name" "$RICE_DIR/gtk-3.0/settings.ini" 2>/dev/null | cut -d= -f2 || echo "Bibata-Modern-Classic")
    ICON_THEME=$(grep "gtk-icon-theme-name" "$RICE_DIR/gtk-3.0/settings.ini" 2>/dev/null | cut -d= -f2 || echo "Papirus-Dark")
    gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark' 2>/dev/null || true
    gsettings set org.gnome.desktop.interface icon-theme "$ICON_THEME" 2>/dev/null || true
    gsettings set org.gnome.desktop.interface cursor-theme "$CURSOR_THEME" 2>/dev/null || true
    gsettings set org.gnome.desktop.interface cursor-size 24 2>/dev/null || true
    gsettings set org.gnome.desktop.interface font-name 'JetBrainsMono Nerd Font 10' 2>/dev/null || true
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' 2>/dev/null || true
    ok "GTK settings applied."
fi

# ── Set cursor via hyprctl ───────────────────────────────────────────────
if command -v hyprctl &>/dev/null; then
    CURSOR_THEME=$(grep "gtk-cursor-theme-name" "$RICE_DIR/gtk-3.0/settings.ini" 2>/dev/null | cut -d= -f2 || echo "Bibata-Modern-Classic")
    hyprctl setcursor "$CURSOR_THEME" 24 2>/dev/null || true
fi

# ── Reload Hyprland ──────────────────────────────────────────────────────
info "Reloading Hyprland..."
if command -v hyprctl &>/dev/null; then
    hyprctl reload 2>/dev/null || warn "hyprctl reload failed (Hyprland may not be running)."
else
    warn "hyprctl not found — Hyprland reload skipped."
fi

# ── Restart services ─────────────────────────────────────────────────────
info "Starting services..."
dunst &>/dev/null &
disown
quickshell &>/dev/null &
disown

# ── Wallpaper transition ─────────────────────────────────────────────────
if command -v swww &>/dev/null; then
    # Ensure swww daemon is running
    swww query &>/dev/null 2>&1 || swww-daemon &>/dev/null &
    sleep 0.5

    WALLPAPER_DIR="$RICE_DIR/wallpapers"
    if [[ -d "$WALLPAPER_DIR" ]]; then
        WALL=$(find "$WALLPAPER_DIR" -type f \( -name '*.png' -o -name '*.jpg' -o -name '*.jpeg' -o -name '*.webp' \) | head -1)
        if [[ -n "$WALL" ]]; then
            info "Setting wallpaper..."
            swww img "$WALL" \
                --transition-type grow \
                --transition-duration 1.5 \
                --transition-fps 60 \
                --transition-pos 0.5,0.5
            ok "Wallpaper set."
        else
            info "No wallpaper images found in $WALLPAPER_DIR — place .png/.jpg files there."
        fi
    fi
fi

# ── Done ──────────────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}${BOLD}✓ Rice switched to: ${MAGENTA}$RICE_NAME${RESET}"
echo ""
