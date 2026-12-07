#!/bin/bash
# Remap CapsLock to act as Super/Win key over remote desktop
# This makes CapsLock function as the Super modifier

echo "Remapping CapsLock to Super key..."

# Remove CapsLock lock functionality and make it act as Super_L
# This remaps CapsLock to be an additional Super key
xmodmap -e "remove Lock = Caps_Lock"
xmodmap -e "keysym Caps_Lock = Super_L"
xmodmap -e "add Mod4 = Super_L Super_R Caps_Lock"

echo "Done! Now CapsLock works as Super key."
echo "Test by pressing CapsLock in the keytest.html page"
echo "To revert: setxkbmap -option"
