#!/usr/bin/env bash
# ============================================================================
# Screenshot — grim + slurp + wl-copy
# Usage: screenshot.sh area | full
# ============================================================================
SAVE_DIR="$HOME/Pictures/Screenshots"
mkdir -p "$SAVE_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="$SAVE_DIR/screenshot_${TIMESTAMP}.png"

take_area() {
    local geometry
    geometry=$(slurp 2>/dev/null)
    if [[ -n "$geometry" ]]; then
        grim -g "$geometry" "$FILENAME"
        wl-copy < "$FILENAME"
        dunstify -a "screenshot" -u low -r 9995 \
            -i camera-photo "󰹑 Screenshot Saved" \
            "Area captured → $FILENAME\nCopied to clipboard."
    fi
}

take_full() {
    grim "$FILENAME"
    wl-copy < "$FILENAME"
    dunstify -a "screenshot" -u low -r 9995 \
        -i camera-photo "󰹑 Screenshot Saved" \
        "Fullscreen captured → $FILENAME\nCopied to clipboard."
}

case "${1:-}" in
    area)
        take_area
        ;;
    full)
        take_full
        ;;
    *)
        echo "Usage: $(basename "$0") area | full"
        exit 1
        ;;
esac
