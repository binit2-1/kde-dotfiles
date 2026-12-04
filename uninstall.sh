#!/usr/bin/env bash
# Restore the newest backup and remove what we added.
set -euo pipefail
B="$(ls -1d "$HOME"/.kde-dotfiles-backup/*/ 2>/dev/null | tail -1 || true)"
systemctl --user disable --now sort-downloads.timer 2>/dev/null || true
rm -f ~/.config/systemd/user/sort-downloads.{service,timer} ~/.local/bin/{fastfetch,fastfetch-art,sort-downloads}
if [ -n "$B" ]; then echo "Restoring from $B"; cp -a "$B"/. /; else echo "No backup found; removed our scripts only."; fi
echo "Log out and back in to reload the desktop."
