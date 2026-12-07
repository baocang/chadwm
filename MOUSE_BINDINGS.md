# chadwm Mouse Bindings

## Window Management

| Action | Binding | Description |
|--------|---------|-------------|
| **Toggle All Tags** | Left-click the status area (CPU/MEM/wifi/clock) | All tags <-> previous view (Super+0-like) |
| **Toggle All Tags (grid icon)** | Click the grid icon right after the tag squares | All tags <-> previous view |
| **Swap/Place Window** | `Alt + Left Click + Drag` | Move window to new position in tiling layout |
| **Resize Horizontal** | `Control + Left Click + Drag` | Adjust master area width (horizontal resize) |
| **Resize Vertical** | `Control + Right Click + Drag` | Adjust client height (vertical resize) |
| **Resize (Floating)** | `Super/Win + Right Click + Drag` | Resize floating windows |
| **Toggle Floating** | `Super/Win + Middle Click` | Toggle floating mode |

## Remote Desktop (xRDP) Note

If Super/Win key doesn't work over RDP, use **CapsLock** instead (remapped to Super):

| Action | Binding (RDP) |
|--------|---------------|
| Swap/Place Window | `Control + Left Click + Drag` |
| Resize Horizontal | `Alt + Left Click + Drag` |
| Toggle Floating | `CapsLock + Middle Click` |
| Resize (Floating) | `CapsLock + Right Click + Drag` |

## To Apply Changes

Restart chadwm:
```bash
# Press Super+Control+Q
# or run:
pkill chadwm && chadwm &
```

## To Restore Original Bindings

If you want to change back:
```bash
cd ~/projects/chadwm/chadwm
git checkout config.def.h
make && sudo make install
```
