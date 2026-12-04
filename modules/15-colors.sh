#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
# Catppuccin Mocha (mauve accent) for apps, icons and cursor. Panel colours come from the panels module.
put "$REPO/files/colors/CatppuccinMochaMauve.colors" "$HOME/.local/share/color-schemes/CatppuccinMochaMauve.colors"
putdir "$REPO/files/icons/catppuccin-mocha-mauve-cursors" "$HOME/.local/share/icons/catppuccin-mocha-mauve-cursors"
put "$REPO/files/bin/build-papirus-mauve" "$HOME/.local/bin/build-papirus-mauve" 755
backup "$HOME/.config/kdeglobals"
run plasma-apply-colorscheme CatppuccinMochaMauve || warn "could not apply colour scheme"
run kwriteconfig6 --file kdeglobals --group General --key AccentColor "203,166,247"
# Cursor: written to config; shows up after next login
run kwriteconfig6 --file kcminputrc --group Mouse --key cursorTheme catppuccin-mocha-mauve-cursors
# Mauve folders (needs git + network); falls back to plain Papirus-Dark
icon=Papirus-Dark
if [ -d "$HOME/.local/share/icons/Papirus-Mocha-Mauve" ] || { [ "$DRY" = 1 ] && false; } || run "$HOME/.local/bin/build-papirus-mauve"; then icon=Papirus-Mocha-Mauve; else warn "mauve folders skipped, keeping Papirus-Dark"; fi
run /usr/libexec/plasma-changeicons "$icon" || true
for g in gtk-3.0 gtk-4.0; do f="$HOME/.config/$g/settings.ini"; [ -f "$f" ] && run sed -i "s/^gtk-icon-theme-name=.*/gtk-icon-theme-name=$icon/;s/^gtk-cursor-theme-name=.*/gtk-cursor-theme-name=catppuccin-mocha-mauve-cursors/" "$f"; done

# Square popups/tooltips (Plasma style built from a script, falls back to Breeze)
put "$REPO/files/bin/build-plasma-square" "$HOME/.local/bin/build-plasma-square" 755
run python3 "$REPO/files/bin/build-plasma-square" "$HOME/.local/share/plasma/desktoptheme/catppuccin-square" >/dev/null
run plasma-apply-desktoptheme catppuccin-square || warn "could not apply Plasma style"

# Lock screen wallpaper + Catppuccin splash
WALL="$HOME/Pictures/Wallpapers/dark-waves.jpg"
run mkdir -p "$HOME/Pictures/Wallpapers"; [ -f "$WALL" ] || run cp "$REPO/assets/wallpapers/dark-waves.jpg" "$WALL"
backup "$HOME/.config/kscreenlockerrc"
for k in Image PreviewImage; do run kwriteconfig6 --file kscreenlockerrc --group Greeter --group Wallpaper --group org.kde.image --group General --key "$k" "file://$WALL"; done
putdir "$REPO/files/splash/Catppuccin-Mocha-Mauve-splash" "$HOME/.local/share/plasma/look-and-feel/Catppuccin-Mocha-Mauve-splash"
backup "$HOME/.config/ksplashrc"
run kwriteconfig6 --file ksplashrc --group KSplash --key Theme Catppuccin-Mocha-Mauve-splash
log "Login screen needs root: sudo bash $REPO/files/sddm/apply-sddm-mocha.sh"
