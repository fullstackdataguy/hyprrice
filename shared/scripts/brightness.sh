#!/usr/bin/env bash
# ============================================================================
# Brightness Control — via brightnessctl
# Usage: brightness.sh up | down
# ============================================================================
STEP=5

get_brightness() {
    brightnessctl -m 2>/dev/null | awk -F, '{gsub(/%/, "", $4); print $4}'
}

get_icon() {
    local val="$1"
    if (( val >= 80 )); then
        echo "󰃠"
    elif (( val >= 50 )); then
        echo "󰃟"
    elif (( val >= 20 )); then
        echo "󰃞"
    else
        echo "󰃝"
    fi
}

notify_brightness() {
    local val
    val=$(get_brightness)
    local icon
    icon=$(get_icon "$val")

    dunstify -a "brightness" -u low -r 9994 -h "int:value:$val" \
        -i display-brightness "$icon ${val}%"
}

case "${1:-}" in
    up)
        brightnessctl set "${STEP}%+" -q
        notify_brightness
        ;;
    down)
        brightnessctl set "${STEP}%-" -q --min-value=1
        notify_brightness
        ;;
    *)
        echo "Usage: $(basename "$0") up | down"
        exit 1
        ;;
esac
