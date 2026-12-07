#!/bin/bash
# Smart restart for chadwm - saves and restores running applications

SAVE_FILE="/tmp/chadwm-windows.$$"

echo "🔄 Saving running applications..."

# Get list of running windows with their WM_CLASS
# Format: "window_class|window_command"
wmctrl -l | while read -r line; do
    # Get window ID
    win_id=$(echo "$line" | awk '{print $1}')

    # Get WM_CLASS (application identifier)
    class=$(xprop -id "$win_id" WM_CLASS 2>/dev/null | grep -oP '"\K[^"]*' | head -1)

    # Get WM_COMMAND (how it was started)
    cmd=$(xprop -id "$win_id" WM_COMMAND 2>/dev/null | grep -oP '"\K[^"]*' | tr '\n' ' ')

    # If no WM_COMMAND, try to guess from WM_CLASS
    if [ -z "$cmd" ]; then
        case "$class" in
            google-chrome|Google-chrome) cmd="google-chrome" ;;
            code|Code|VSCode) cmd="code --no-sandbox" ;;
            onlyoffice-desktopeditors|OnlyOffice) cmd="onlyoffice-desktopeditors" ;;
            xterm|XTerm) cmd="xterm" ;;
            firefox|Firefox) cmd="firefox" ;;
            *) cmd="$class" ;;
        esac
    fi

    # Only save if we have something
    if [ -n "$class" ]; then
        echo "$class|$cmd" >> "$SAVE_FILE"
    fi
done

# Count saved windows
window_count=$(wc -l < "$SAVE_FILE" 2>/dev/null || echo "0")
echo "✅ Saved $window_count windows"

# Restart chadwm
echo "🔄 Restarting chadwm..."
killall -HUP chadwm

# Wait for chadwm to be ready
sleep 2

# Restore windows
echo "🔄 Restoring applications..."
while IFS='|' read -r class cmd; do
    echo "  → Starting $class ($cmd)"
    $cmd &
    sleep 0.2
done < "$SAVE_FILE"

# Cleanup
rm -f "$SAVE_FILE"

echo "✅ Restart complete!"
