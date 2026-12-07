# Claude Code Configuration for chadwm

## System Rules

### Sudo Usage
**CRITICAL: You can use sudo without password, but you MUST confirm with the user BEFORE executing any sudo command.**

- This rule applies **everywhere** - all projects, all sessions, including new sessions
- Even though the system is configured for passwordless sudo, **always ask first**
- Wait for explicit user approval before running any command with sudo

### Example:
```
❌ Bad:  sudo make install
✅ Good: "I need to run 'sudo make install' to install chadwm. May I proceed?"
```

## Build & Install

After making config changes, run:
```bash
cd ~/.config/chadwm/chadwm
make clean && sudo make install
```

Then restart chadwm: `Super+Shift+R`
