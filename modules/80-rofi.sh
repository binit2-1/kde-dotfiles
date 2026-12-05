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
# rofi extras: power menu, emoji, clipboard history, calculator (files/bin/rofi-tools)
put "$REPO/files/bin/rofi-tools" "$HOME/.local/bin/rofi-tools" 755
for t in power:Meta+Escape emoji:Meta+. clip:Meta+V calc:Meta+C; do
  id="${t%%:*}"; key="${t#*:}"
  template "$REPO/files/applications/rofi-$id.desktop.tmpl" "$HOME/.local/share/applications/rofi-$id.desktop"
  run kwriteconfig6 --file kglobalshortcutsrc --group services --group "rofi-$id.desktop" --key _launch "$key"
done
# Free those keys from KDE's own emoji picker and the Klipper popup
run kwriteconfig6 --file kglobalshortcutsrc --group services --group org.kde.plasma.emojier.desktop --key _launch "none"
run kwriteconfig6 --file kglobalshortcutsrc --group plasmashell --key show-on-mouse-pos "none,Meta+V,Show Clipboard Items at Mouse Position"
have rofimoji || warn "emoji picker needs rofimoji and wl-clipboard (Fedora: sudo dnf install rofimoji wl-clipboard)"
have qalc || warn "calculator needs qalculate and wl-clipboard (Fedora: sudo dnf install qalculate wl-clipboard)"
have rofi || warn "rofi is not installed (sudo dnf install rofi); Alt+Space will open KRunner until you do"
warn "Log out and back in once so the new shortcuts are picked up."
