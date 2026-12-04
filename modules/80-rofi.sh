#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
# rofi (Catppuccin Mocha) replaces KRunner on Alt+Space. If rofi is missing, the launcher falls back to KRunner.
put "$REPO/files/config/rofi/config.rasi" "$HOME/.config/rofi/config.rasi"
put "$REPO/files/config/rofi/catppuccin-mocha.rasi" "$HOME/.config/rofi/catppuccin-mocha.rasi"
put "$REPO/files/bin/rofi-launcher" "$HOME/.local/bin/rofi-launcher" 755
template "$REPO/files/applications/rofi-launcher.desktop.tmpl" "$HOME/.local/share/applications/rofi-launcher.desktop"
backup "$HOME/.config/kglobalshortcutsrc"
run kwriteconfig6 --file kglobalshortcutsrc --group services --group rofi-launcher.desktop --key _launch "Alt+Space"
run kwriteconfig6 --file kglobalshortcutsrc --group services --group org.kde.krunner.desktop --key _launch "none"
run kwriteconfig6 --file kglobalshortcutsrc --group services --group org.kde.krunner.desktop --key RunClipboard "none"
have rofi || warn "rofi is not installed (sudo dnf install rofi); Alt+Space will open KRunner until you do"
warn "Log out and back in once so the new Alt+Space shortcut is picked up."
