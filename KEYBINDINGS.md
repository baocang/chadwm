# Chadwm Keybindings

**Modifier Keys:**
- `Super` = Mod4Mask (Windows/Command key)
- `Alt` = Mod1Mask
- `Ctrl` = ControlMask
- `Shift` = ShiftMask

---

## Application Launchers

| Keybinding | Action |
|------------|--------|
| `Super + c` | Launch rofi app launcher |
| `Super + Enter` | Launch terminal (xterm) |
| `Super + b` | Launch Google Chrome |
| `Super + e` | Launch VS Code |
| `Super + d` | Launch OnlyOffice |
| `Super + v` | Launch VLC |
| `Super + g` | Launch Bottom (system monitor) |
| `Super + Shift + d` | Display settings (resolution & scaling) |

---

## Window Management

| Keybinding | Action |
|------------|--------|
| `Super + q` | Kill focused window |
| `Super + Tab` | View all tags |
| `Super + f` | Toggle fullscreen |
| `Super + j` | Focus next window |
| `Super + k` | Focus previous window |
| `Super + Shift + j` | Move window down in stack |
| `Super + Shift + k` | Move window up in stack |
| `Super + Shift + Return` | Zoom focused window (swap with master) |
| `Super + s` | Window switcher |
| `Super + `` ` `` | Restore all hidden windows |
| `Super + Ctrl + e` | Hide focused window |
| `Super + Ctrl + Shift + e` | Restore hidden window |

---

## Layout Management

| Keybinding | Action |
|------------|--------|
| `Super + Space` | Cycle through layouts |
| `Super + t` | Tile layout (default) |
| `Super + Shift + f` | Monocle layout |
| `Super + m` | Spiral layout |
| `Super + Ctrl + g` | Gapless grid layout |
| `Super + Ctrl + ,` | Previous layout |
| `Super + Ctrl + .` | Next layout |

**Note:** Tab mode and floating layout are disabled.

---

## Master Area & Window Sizing

| Keybinding | Action |
|------------|--------|
| `Super + h` | Decrease master area size (-5%) |
| `Super + l` | Increase master area size (+5%) |
| `Super + Shift + h` | Increase focused window size (+25%) |
| `Super + Shift + l` | Decrease focused window size (-25%) |
| `Super + Shift + o` | Reset window factor to default |
| `Super + i` | Increase number of master windows |
| `Super + d` | Decrease number of master windows |

---

## Gaps Management

| Keybinding | Action |
|------------|--------|
| `Super + Ctrl + t` | Toggle gaps on/off |
| `Super + Ctrl + i` | Increase all gaps |
| `Super + Ctrl + d` | Decrease all gaps |
| `Super + Ctrl + Shift + d` | Reset gaps to default |

### Inner Gaps
| Keybinding | Action |
|------------|--------|
| `Super + Shift + i` | Increase inner gaps |
| `Super + Ctrl + Shift + i` | Decrease inner gaps |

### Outer Gaps
| Keybinding | Action |
|------------|--------|
| `Super + Ctrl + o` | Increase outer gaps |
| `Super + Ctrl + Shift + o` | Decrease outer gaps |

---

## Border Size

| Keybinding | Action |
|------------|--------|
| `Super + Shift + -` | Decrease border size |
| `Super + Shift + p` | Increase border size |
| `Super + Shift + w` | Reset border to default |

---

## Tag (Workspace) Management

| Keybinding | Action |
|------------|--------|
| `Super + 1-9` | View tag 1-9 |
| `Super + Ctrl + 1-9` | Toggle view of tag 1-9 |
| `Super + Shift + 1-9` | **Move focused window to tag 1-9** |
| `Super + Ctrl + Shift + 1-9` | Toggle tag on focused window |
| `Super + 0` | View all tags |
| `Super + Shift + 0` | Move window to all tags |
| `Super + Left` | View previous tag |
| `Super + Right` | View next tag |

---

## Monitor Management

| Keybinding | Action |
|------------|--------|
| `Super + ,` (comma) | Focus previous monitor |
| `Super + .` (period) | Focus next monitor |
| `Super + Shift + ,` | Move window to previous monitor |
| `Super + Shift + .` | Move window to next monitor |

---

## Bar & UI

| Keybinding | Action |
|------------|--------|
| `Super + Shift + b` | Toggle bar |

**Note:** Tab mode and layout indicator are disabled.

---

## Screenshots

| Keybinding | Action |
|------------|--------|
| `Super + u` | Screenshot selection → `~/downloads/` |
| `Super + Ctrl + u` | Screenshot fullscreen → `~/downloads/` |

**File format:** `screenshot-YYYYMMDD-HHMMSS.png`

---

## Media & Brightness

| Keybinding | Action |
|------------|--------|
| `XF86AudioRaiseVolume` | Increase volume (+5%) |
| `XF86AudioLowerVolume` | Decrease volume (-5%) |
| `XF86AudioMute` | Toggle mute |
| `XF86MonBrightnessUp` | Increase brightness |
| `XF86MonBrightnessDown` | Decrease brightness |

---

## System

| Keybinding | Action |
|------------|--------|
| `Super + Ctrl + q` | Kill chadwm (logout) |
| `Super + Shift + r` | Restart chadwm (reload config) |

---

## Mouse Bindings

| Click | Action |
|-------|--------|
| `Super + Left-drag` | Move/swap windows |
| `Super + Right-drag` | Resize windows |
| `Ctrl + Left-drag` | Adjust master area size |
| `Ctrl + Right-drag` | Adjust client factor (window size) |
| `Alt + Left-drag` | Move/swap windows |
| `Alt + Right-drag` | Resize windows |

---

## Tag Bar (Mouse)

| Click | Action |
|-------|--------|
| `Left-click tag` | View tag |
| `Right-click tag` | Toggle view of tag |
| `Super + Left-click tag` | Move window to tag |
| `Super + Right-click tag` | Toggle tag on window |

---

## Disabled Features

The following features have been disabled:
- Tab mode (`Super + Ctrl + w`)
- Floating layout (`Super + Shift + Space`)
- Floating layout shortcut (`Super + Ctrl + Shift + t`)
- Layout indicator display
- Layout button click on bar

---

*Last updated: 2026-03-02*
