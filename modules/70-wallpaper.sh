#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
# Copies every image in assets/wallpapers to ~/Pictures/Wallpapers and sets dark-waves.jpg as the wallpaper.
dest="$HOME/Pictures/Wallpapers"; run mkdir -p "$dest"
for f in "$REPO"/assets/wallpapers/*; do [ -e "$dest/$(basename "$f")" ] || run cp "$f" "$dest/"; done
WALL="${WALLPAPER:-$dest/dark-waves.jpg}"
# plasma-apply talks to the live desktop, so never run it from a test HOME (it would point the real wallpaper at a temp folder).
real_home="$(getent passwd "$(id -un)" | cut -d: -f6)"
if [ "$HOME" != "$real_home" ]; then warn "test HOME: wallpaper copied but not applied"
elif [ -f "$WALL" ] && have plasma-apply-wallpaperimage; then run plasma-apply-wallpaperimage "$WALL" >/dev/null || warn "could not set wallpaper (needs a running Plasma session)"
else warn "wallpaper not set"; fi
