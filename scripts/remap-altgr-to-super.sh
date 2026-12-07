#!/bin/bash
# Remap Right Alt (AltGr/ISO_Level3_Shift) to act as Super key
# Use this if you prefer AltGr over CapsLock

echo "Remapping Right Alt (AltGr) to Super key..."

# Right Alt is usually ISO_Level3_Shift or Alt_R
# We'll remap it to Super_R
xmodmap -e "remove Mod5 = ISO_Level3_Shift"
xmodmap -e "keysym ISO_Level3_Shift = Super_R"
xmodmap -e "add Mod4 = Super_L Super_R"

echo "Done! Now Right Alt works as Super key."
echo "To revert: setxkbmap -option"
