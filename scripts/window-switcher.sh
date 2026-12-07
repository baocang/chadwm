#!/bin/bash
# Window Switcher for Chadwm
# Lists all windows and allows you to focus/bring them back

# Try to get list of windows using xdotool or wmctrl
if command -v wmctrl &> /dev/null; then
    # Use rofi to show window list
    selected=$(wmctrl -l | awk '{$3=""; $2=""; $1=""; print substr($0,4)}' | rofi -dmenu -i -p "Windows: " -theme-str 'window { width: 50%; }')

    if [ -n "$selected" ]; then
        # Find the window ID and focus it
        win_id=$(wmctrl -l | grep "$selected" | awk '{print $1}' | head -1)
        if [ -n "$win_id" ]; then
            wmctrl -i -a "$win_id"
        fi
    fi
elif command -v xdotool &> /dev/null; then
    # Fallback to xdotool
    windows=$(xdotool search --name "" | while read id; do
        name=$(xdotool getwindowname "$id" 2>/dev/null)
        class=$(xdotool getwindowclassname "$id" 2>/dev/null)
        echo "$name ($class) | ID:$id"
    done)

    selected=$(echo "$windows" | rofi -dmenu -i -p "Windows: ")

    if [ -n "$selected" ]; then
        win_id=$(echo "$selected" | grep -o 'ID:[0-9]*' | cut -d: -f2)
        if [ -n "$win_id" ]; then
            xdotool windowactivate "$win_id"
        fi
    fi
else
    # No tools available, show notification
    notify-send "Window Switcher" "Install 'wmctrl' or 'xdotool' for window switching\nsudo apt install wmctrl xdotool" 2>/dev/null || \
    echo "Error: Install wmctrl or xdotool"
fi
