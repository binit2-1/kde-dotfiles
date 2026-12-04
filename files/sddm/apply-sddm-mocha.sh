#!/usr/bin/env bash
# Login screen (SDDM "silent" theme): Catppuccin Mocha with mauve accents and the dark-waves wallpaper.
# Run as root:  sudo bash files/sddm/apply-sddm-mocha.sh
# Undo:         sudo cp /usr/share/sddm/themes/silent/metadata.desktop.bak /usr/share/sddm/themes/silent/metadata.desktop
set -euo pipefail
[ "$(id -u)" = 0 ] || { echo "Run with sudo"; exit 1; }
HERE="$(cd "$(dirname "$0")" && pwd)"
T=/usr/share/sddm/themes/silent
[ -d "$T" ] || { echo "SDDM theme 'silent' not found at $T"; exit 1; }
WALL="$HERE/../../assets/wallpapers/dark-waves.jpg"
[ -f "$WALL" ] || WALL="${SUDO_USER:+/home/$SUDO_USER}/Pictures/Wallpapers/dark-waves.jpg"
install -m 644 "$WALL" "$T/backgrounds/dark-waves.jpg"
sed -e 's/#89dceb/#cba6f7/g; s/#74c7ec/#cba6f7/g' \
    -e 's/^background = ""/background = "dark-waves.jpg"/' \
    -e 's/^use-background-color = true/use-background-color = false/' \
    "$T/configs/catppuccin-mocha.conf" > "$T/configs/catppuccin-mocha-mauve.conf"
[ -f "$T/metadata.desktop.bak" ] || cp "$T/metadata.desktop" "$T/metadata.desktop.bak"
sed -i 's|^ConfigFile=.*|ConfigFile=configs/catppuccin-mocha-mauve.conf|' "$T/metadata.desktop"
grep -q '^Current=silent' /etc/sddm.conf 2>/dev/null || echo "Note: SDDM's current theme is not 'silent'; set Current=silent under [Theme] in /etc/sddm.conf"
echo "Login screen set to Catppuccin Mocha (mauve) with dark-waves. You'll see it at next login."
