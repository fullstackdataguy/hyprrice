#!/usr/bin/env bash
# ============================================================================
# Volume Control — PipeWire/WirePlumber via wpctl
# Usage: volume.sh up | down | mute
# ============================================================================
STEP=5

get_volume() {
    wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null | awk '{printf "%.0f", $2 * 100}'
}

get_mute() {
    wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null | grep -q MUTED && echo "yes" || echo "no"
}

get_icon() {
    local vol="$1"
    local muted="$2"
    if [[ "$muted" == "yes" ]]; then
        echo "󰝟"
    elif (( vol >= 70 )); then
        echo "󰕾"
    elif (( vol >= 30 )); then
        echo "󰖀"
    else
        echo "󰕿"
    fi
}

notify_volume() {
    local vol
    vol=$(get_volume)
    local muted
    muted=$(get_mute)
    local icon
    icon=$(get_icon "$vol" "$muted")

    if [[ "$muted" == "yes" ]]; then
        dunstify -a "volume" -u low -r 9993 -h "int:value:0" \
            -i audio-volume-muted "$icon Muted"
    else
        dunstify -a "volume" -u low -r 9993 -h "int:value:$vol" \
            -i audio-volume-high "$icon ${vol}%"
    fi
}

case "${1:-}" in
    up)
        wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ "${STEP}%+"
        notify_volume
        ;;
    down)
        wpctl set-volume @DEFAULT_AUDIO_SINK@ "${STEP}%-"
        notify_volume
        ;;
    mute)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
        notify_volume
        ;;
    *)
        echo "Usage: $(basename "$0") up | down | mute"
        exit 1
        ;;
esac
