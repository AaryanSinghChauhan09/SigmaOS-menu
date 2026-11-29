#!/bin/bash
# tools-sigmaos.sh - Interconnect tool for SigmaOS-omarchy-menu
# Provides integration with other SigmaOS components.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() {
    cat <<EOF
Usage: tools-sigmaos.sh <command> [args]

Commands:
  info        Show component information
  menu        Show main menu
  apps        Show applications menu
  system      Show system menu
  settings    Show settings menu
  power       Show power menu
  theme       Show theme selector
  update      Check for updates
  peers       List peer components
  link        Link with peer components
  status      Show component status
  sync        Sync with peer components

Examples:
  tools-sigmaos.sh info
  tools-sigmaos.sh menu
  tools-sigmaos.sh apps
  tools-sigmaos.sh power
EOF
}

case "${1:-}" in
    info)
        echo "Component: SigmaOS-omarchy-menu"
        echo "Kind: tool"
        echo "Version: 0.1.0"
        echo "Provides: app-launcher, omarchy-menu, application-menu"
        echo "Depends: fzf, sigmaos-theme-picker, sigmaos-update"
        ;;
    menu)
        shift
        "$SCRIPT_DIR/sigmaos-omarchy-menu" "$@"
        ;;
    apps)
        "$SCRIPT_DIR/sigmaos-omarchy-menu" --apps
        ;;
    system)
        "$SCRIPT_DIR/sigmaos-omarchy-menu" --system
        ;;
    settings)
        "$SCRIPT_DIR/sigmaos-omarchy-menu" --settings
        ;;
    power)
        "$SCRIPT_DIR/sigmaos-omarchy-menu" --power
        ;;
    theme)
        "$SCRIPT_DIR/sigmaos-omarchy-menu" --theme
        ;;
    update)
        "$SCRIPT_DIR/sigmaos-omarchy-menu" --update
        ;;
    peers)
        echo "Peer components:"
        echo "  - fzf (fuzzy finder)"
        echo "  - SigmaOS-theme-picker (theme selection)"
        echo "  - SigmaOS-update-system (system updates)"
        echo "  - SigmaOS-system-profile (system config)"
        ;;
    link)
        echo "Linking with peers..."
        for peer in fzf sigmaos-theme-picker sigmaos-update; do
            if command -v "$peer" &>/dev/null || [[ -f "/usr/local/bin/$peer" ]]; then
                echo "  ✓ $peer found"
            else
                echo "  ✗ $peer not found"
            fi
        done
        ;;
    status)
        echo "SigmaOS-omarchy-menu status:"
        echo "  Script: $SCRIPT_DIR/sigmaos-omarchy-menu"
        echo "  Executable: $(test -x "$SCRIPT_DIR/sigmaos-omarchy-menu" && echo yes || echo no)"
        echo "  fzf available: $(command -v fzf &>/dev/null && echo yes || echo no)"
        ;;
    sync)
        echo "Syncing menu entries..."
        # Update desktop database
        if command -v update-desktop-database &>/dev/null; then
            update-desktop-database "${XDG_DATA_HOME:-$HOME/.local/share}/applications" 2>/dev/null || true
        fi
        ;;
    *)
        usage
        exit 1
        ;;
esac
