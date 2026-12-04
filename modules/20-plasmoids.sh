#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
# Punchi Dock (with our click-cycle + horizontal preview patches already applied) and Panel Colorizer
for p in org.kde.plasma.punchi-dock-remastered luisbocanegra.panel.colorizer; do
  putdir "$REPO/files/plasmoids/$p" "$HOME/.local/share/plasma/plasmoids/$p"
done
