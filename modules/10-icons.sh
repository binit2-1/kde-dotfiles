#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
# Base icon theme: Papirus-Dark (installed by the packages module). The colors module
# then switches to Papirus-Mocha-Mauve (same icons, mauve folders) when it can build it.
if [ "$(kreadconfig6 --file kdeglobals --group Icons --key Theme 2>/dev/null)" != Papirus-Mocha-Mauve ]; then
  backup "$HOME/.config/kdeglobals"
  run /usr/libexec/plasma-changeicons Papirus-Dark || run kwriteconfig6 --file kdeglobals --group Icons --key Theme Papirus-Dark
fi
