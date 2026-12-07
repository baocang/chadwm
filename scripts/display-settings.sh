#!/bin/sh
# display-settings.sh - adjust resolution & scaling at runtime
# Usage:
#   display-settings.sh              -> rofi menu
#   display-settings.sh res 1920x1080
#   display-settings.sh scale 1      # 1 / 1.5 / 2 / auto

CONF="$HOME/.config/chadwm/hidpi.conf"

# -- get active output name --------------------------------------------------
get_output() {
    xrandr | awk '/ connected/ {print $1; exit}'
}

# -- apply resolution --------------------------------------------------------
apply_res() {
    OUTPUT=$(get_output)
    RES="$1"
    W=$(echo "$RES" | cut -dx -f1)
    H=$(echo "$RES" | cut -dx -f2)

    # add mode if not already listed
    if ! xrandr | grep -qE "^\s+${W}x${H}"; then
        MODELINE=$(cvt "$W" "$H" 60 | grep Modeline | sed 's/Modeline //')
        MODENAME=$(echo "$MODELINE" | awk '{print $1}' | tr -d '"')
        MODEARGS=$(echo "$MODELINE" | cut -d' ' -f2-)
        xrandr --newmode "$MODENAME" $MODEARGS 2>/dev/null || true
        xrandr --addmode "$OUTPUT" "$MODENAME" 2>/dev/null || true
    fi

    xrandr --output "$OUTPUT" --mode "${W}x${H}" && \
        notify-send "Resolution" "Switched to ${W}x${H}" 2>/dev/null || true
    echo "Resolution: ${W}x${H}"
}

# -- apply scaling (takes effect immediately, no WM restart needed) ----------
apply_scale() {
    NEW_SCALE="$1"

    case "$NEW_SCALE" in
        1|1.5|2|auto|AUTO) ;;
        *) echo "Error: scale must be 1 / 1.5 / 2 / auto"; return 1 ;;
    esac

    # 1. update config file
    if [ "$NEW_SCALE" = "auto" ] || [ "$NEW_SCALE" = "AUTO" ]; then
        sed -i "s/^SCALE=.*/SCALE=AUTO/" "$CONF"
        NEW_SCALE=AUTO
    else
        sed -i "s/^SCALE=.*/SCALE=${NEW_SCALE}/" "$CONF"
    fi

    # 2. re-source apply-scale.sh (updates Xft.dpi via xrdb)
    . "$HOME/.config/chadwm/scripts/apply-scale.sh"

    # 3. restart status bar so bar font refreshes immediately
    pkill -f "bar.sh" 2>/dev/null; sleep 0.3
    dash ~/.config/chadwm/scripts/bar.sh &

    notify-send "Scaling" "Set to ${NEW_SCALE}x  (new windows use new scale; restart WM for full effect)" 2>/dev/null || true
    echo "Scale -> ${NEW_SCALE}"
}

# -- rofi menu ---------------------------------------------------------------
menu() {
    CUR_SCALE=$(grep -E '^SCALE=' "$CONF" 2>/dev/null | cut -d= -f2 | tr -d ' ')
    CUR_RES=$(xrandr | awk '/ connected/{found=1} found && /\*/{print $1; exit}')

    PROMPT="Display  [res: ${CUR_RES:-?}  scale: ${CUR_SCALE:-AUTO}]"

    CHOICE=$(printf '%s\n' \
        "res  1920x1080   1080p" \
        "res  2560x1440   1440p / 2K" \
        "res  3840x2160   2160p / 4K" \
        "res  2560x1600   16:10" \
        "scale  AUTO      follow client DPI" \
        "scale  1x        96 DPI  standard" \
        "scale  1.5x      144 DPI  2K" \
        "scale  2x        192 DPI  4K / Retina" \
        | rofi -dmenu -no-show-icons \
               -p "$PROMPT" \
               -theme-str 'window {width: 520;} listview {lines: 8;}')

    case "$CHOICE" in
        "res  1920x1080"*)  apply_res 1920x1080 ;;
        "res  2560x1440"*)  apply_res 2560x1440 ;;
        "res  3840x2160"*)  apply_res 3840x2160 ;;
        "res  2560x1600"*)  apply_res 2560x1600 ;;
        "scale  AUTO"*)     apply_scale auto    ;;
        "scale  1x"*)       apply_scale 1       ;;
        "scale  1.5x"*)     apply_scale 1.5     ;;
        "scale  2x"*)       apply_scale 2       ;;
    esac
}

# -- entry point -------------------------------------------------------------
case "$1" in
    res)     apply_res "$2"   ;;
    scale)   apply_scale "$2" ;;
    menu|"") menu             ;;
    *) printf "Usage:\n  display-settings.sh\n  display-settings.sh res WxH\n  display-settings.sh scale [1|1.5|2|auto]\n" ;;
esac
