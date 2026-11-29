# SigmaOS-omarchy-menu

Application launcher for SigmaOS, inspired by Omarchy's menu system.

## Overview

`sigmaos-omarchy-menu` provides a unified menu interface for launching applications, managing system settings, and accessing power options. Uses `fzf` for fuzzy selection.

## Features

- **Application launcher**: Browse and launch installed applications
- **System menu**: Access system tools and utilities
- **Settings menu**: Quick access to system settings
- **Power menu**: Reboot, shutdown, suspend, etc.
- **Theme selector**: Switch between SigmaOS themes
- **Update checker**: Check for system updates

## Usage

```bash
# Show main menu
sigmaos-omarchy-menu

# Direct to specific menu
sigmaos-omarchy-menu --apps
sigmaos-omarchy-menu --system
sigmaos-omarchy-menu --settings
sigmaos-omarchy-menu --power
sigmaos-omarchy-menu --theme
sigmaos-omarchy-menu --update
```

## Requirements

- `fzf` - Fuzzy finder for menu selection
- SigmaOS tools (optional but recommended)

## Menu Structure

### Applications
- All `.desktop` files from `/usr/share/applications`
- SigmaOS-specific tools
- Custom applications

### System
- Package manager
- Update system
- Disk usage
- System monitor
- Process list
- Network info
- Disk info

### Settings
- Theme picker
- Wallpaper
- Display settings
- Audio settings
- Network settings
- Bluetooth
- Keyboard/mouse settings

### Power
- Reboot
- Shutdown
- Suspend
- Hibernate
- Lock screen
- Logout
- Switch user

## See Also

- [[SigmaOS-theme-picker]] - Theme selection
- [[SigmaOS-update-system]] - System updates
- [[SigmaOS-system-profile]] - System configuration
