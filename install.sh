#!/usr/bin/env bash
# ============================================================================
# HyprRice — Arch Linux Dependency Installer
# ============================================================================
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
RESET='\033[0m'

info()  { echo -e "${CYAN}[INFO]${RESET}  $*"; }
ok()    { echo -e "${GREEN}[OK]${RESET}    $*"; }
warn()  { echo -e "${YELLOW}[WARN]${RESET}  $*"; }
error() { echo -e "${RED}[ERR]${RESET}   $*"; exit 1; }

# ── Verify Arch Linux ──────────────────────────────────────────────────────
if [[ ! -f /etc/arch-release ]]; then
    error "This installer targets Arch Linux only."
fi
info "Detected Arch Linux."

# ── Pacman packages ────────────────────────────────────────────────────────
PACMAN_PKGS=(
    # Compositor & Wayland core
    hyprland
    xdg-desktop-portal-hyprland
    xorg-xwayland
    polkit-kde-agent

    # Terminal
    kitty

    # Shell utilities
    rofi-wayland
    dunst
    libnotify

    # Wallpaper
    swww

    # Screenshot
    grim
    slurp
    wl-clipboard

    # Audio
    pipewire
    wireplumber
    pipewire-pulse
    pipewire-alsa
    cava

    # System info
    fastfetch

    # Idle & Lock
    hypridle
    hyprlock

    # Qt6 (for Quickshell)
    qt6-base
    qt6-declarative
    qt6-wayland
    qt6-svg
    qt6-5compat

    # Fonts
    ttf-jetbrains-mono-nerd
    ttf-font-awesome
    noto-fonts-emoji

    # Theming, Icons, Cursors, Qt configuration
    qt6ct
    papirus-icon-theme
    gnome-themes-extra

    # Utilities
    jq
    brightnessctl
    playerctl
    bc

    # Dev environment
    zsh zsh-autosuggestions zsh-syntax-highlighting zsh-completions starship
    fzf zoxide bat ripgrep fd neovim git github-cli lazygit podman tmux base-devel ghostty opencode
)

info "Installing pacman packages..."
sudo pacman -S --needed --noconfirm "${PACMAN_PKGS[@]}" || {
    warn "Some packages may not be in the official repos. Trying individually..."
    for pkg in "${PACMAN_PKGS[@]}"; do
        sudo pacman -S --needed --noconfirm "$pkg" 2>/dev/null || warn "Skipped: $pkg"
    done
}
ok "Pacman packages installed."

# ── AUR packages (Quickshell) ──────────────────────────────────────────────
AUR_HELPER=""
if command -v yay &>/dev/null; then
    AUR_HELPER="yay"
elif command -v paru &>/dev/null; then
    AUR_HELPER="paru"
else
    warn "No AUR helper found. Installing yay..."
    sudo pacman -S --needed --noconfirm git base-devel
    TMPDIR_YAY=$(mktemp -d)
    git clone https://aur.archlinux.org/yay-bin.git "$TMPDIR_YAY/yay-bin"
    (cd "$TMPDIR_YAY/yay-bin" && makepkg -si --noconfirm)
    rm -rf "$TMPDIR_YAY"
    AUR_HELPER="yay"
fi

info "Installing AUR packages via $AUR_HELPER..."
$AUR_HELPER -S --needed --noconfirm quickshell-git bibata-cursor-theme 2>/dev/null || {
    warn "Some AUR packages failed to install. Retrying individually..."
    $AUR_HELPER -S --needed --noconfirm quickshell-git 2>/dev/null || warn "quickshell-git install failed."
    $AUR_HELPER -S --needed --noconfirm bibata-cursor-theme 2>/dev/null || warn "bibata-cursor-theme install failed."
}
ok "AUR packages installed."

# ── Personal apps (repo or AUR) ───────────────────────────────────────────
read -rp "Install personal apps from packages/personal.txt? [y/N] " yn || yn=""
if [[ "$yn" == [yY]* ]]; then
    mapfile -t APPS < <(grep -vE '^[[:space:]]*(#|$)' "$(cd "$(dirname "$0")" && pwd)/packages/personal.txt")
    for app in "${APPS[@]}"; do
        "$AUR_HELPER" -S --needed --noconfirm "$app" || warn "Skipped: $app"
    done
fi

# ── Create XDG directories ────────────────────────────────────────────────
info "Creating XDG directories..."
mkdir -p ~/.config/{hypr,kitty,cava,dunst,rofi,fastfetch,quickshell,gtk-3.0,gtk-4.0,qt6ct}
mkdir -p ~/Pictures/Screenshots
ok "XDG directories ready."

# ── Make scripts executable ───────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
info "Making scripts executable..."
chmod +x "$SCRIPT_DIR/switch.sh"
chmod +x "$SCRIPT_DIR/shared/scripts/"*.sh 2>/dev/null || true
ok "Scripts are executable."

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi

if [[ ! -d "$HOME/.local/share/fzf-tab" ]]; then
    git clone --depth=1 https://github.com/Aloxaf/fzf-tab "$HOME/.local/share/fzf-tab"
fi

# ── Git identity (kept out of the repo) ───────────────────────────────────
for key in user.name user.email; do
    if ! git config --global "$key" >/dev/null; then
        read -rp "Git $key (blank to skip): " val || val=""
        [[ -z "$val" ]] || git config --global "$key" "$val"
    fi
done
echo "Optional: 'chsh -s /usr/bin/zsh' for Zsh, 'gh auth login' for GitHub."

# ── Done ──────────────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}${BOLD}✓ Installation complete!${RESET}"
echo ""
echo -e "  Next steps:"
echo -e "    ${CYAN}./switch.sh rice1${RESET}   — Activate the Void (cyberpunk) rice"
echo -e "    ${CYAN}./switch.sh rice2${RESET}   — Activate the Forest (nature) rice"
echo -e "    ${CYAN}./switch.sh rice3${RESET}   — Activate the Arctic (nordic) rice"
echo ""
