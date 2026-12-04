#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
for t in YAMIS YAMIS-Dock; do putdir "$REPO/files/icons/$t" "$HOME/.local/share/icons/$t"; done
# Dolphin and the rest of the system: Papirus-Dark. The dock uses explicit YAMIS-Dock paths.
if [ "$(kreadconfig6 --file kdeglobals --group Icons --key Theme 2>/dev/null)" != Papirus-Dark ]; then
  backup "$HOME/.config/kdeglobals"
  run /usr/libexec/plasma-changeicons Papirus-Dark || run kwriteconfig6 --file kdeglobals --group Icons --key Theme Papirus-Dark
fi
