#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
# Notification popups top-right (fixes the clipped popup)
backup "$HOME/.config/plasmanotifyrc"
run kwriteconfig6 --file plasmanotifyrc --group Notifications --key PopupPosition TopRight
# Font for the desktop clock (Geist Pixel Square, SIL OFL)
put "$REPO/files/fonts/geist-pixel/GeistPixel-Square.otf" "$HOME/.local/share/fonts/Geist/GeistPixel-Square.otf"
run fc-cache -f "$HOME/.local/share/fonts"
# Panel layout (one bottom panel: launcher, apps, tray, clock). Must be written while plasmashell is stopped.
plasma_stop
template "$REPO/files/config/plasma-org.kde.plasma.desktop-appletsrc.tmpl" "$HOME/.config/plasma-org.kde.plasma.desktop-appletsrc"
plasma_start
