#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
put "$REPO/files/config/ghostty/config" "$HOME/.config/ghostty/config"
put "$REPO/files/config/ghostty/border.css" "$HOME/.config/ghostty/border.css"
[ -d "$REPO/files/config/ghostty/themes" ] && putdir "$REPO/files/config/ghostty/themes" "$HOME/.config/ghostty/themes"
# Window title bar: yellow/green/red dots on the right
putdir "$REPO/files/aurorae/CatppuccinMocha" "$HOME/.local/share/aurorae/themes/CatppuccinMocha"
run kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.kwin.aurorae
run kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme __aurorae__svg__CatppuccinMocha
have qdbus6 && run qdbus6 org.kde.KWin /KWin reconfigure >/dev/null 2>&1 || true
# Move windows with Meta+left-drag, resize with Meta+right-drag (Ghostty has no title bar)
run kwriteconfig6 --file kwinrc --group MouseBindings --key CommandAllKey Meta
run kwriteconfig6 --file kwinrc --group MouseBindings --key CommandAll1 Move
run kwriteconfig6 --file kwinrc --group MouseBindings --key CommandAll3 Resize
run qdbus-qt6 org.kde.KWin /KWin reconfigure
# btop: Catppuccin Mocha theme
put "$REPO/files/config/btop/themes/catppuccin_mocha.theme" "$HOME/.config/btop/themes/catppuccin_mocha.theme"
if [ -f "$HOME/.config/btop/btop.conf" ]; then
  backup "$HOME/.config/btop/btop.conf"
  run sed -i "s|^color_theme = .*|color_theme = \"$HOME/.config/btop/themes/catppuccin_mocha.theme\"|" "$HOME/.config/btop/btop.conf"
else
  run mkdir -p "$HOME/.config/btop"
  [ "$DRY" = 1 ] || echo "color_theme = \"$HOME/.config/btop/themes/catppuccin_mocha.theme\"" > "$HOME/.config/btop/btop.conf"
fi
# Frosted blur behind Ghostty and rofi (Better Blur DX, installed by the packages module). Square corners.
if rpm -q kwin-effects-better-blur-dx >/dev/null 2>&1; then
  G=Effect-better-blur-dx
  run kwriteconfig6 --file kwinrc --group "$G" --key WindowClasses "com.mitchellh.ghostty
rofi"
  run kwriteconfig6 --file kwinrc --group "$G" --key BlurMatching true
  run kwriteconfig6 --file kwinrc --group "$G" --key BlurNonMatching false
  run kwriteconfig6 --file kwinrc --group "$G" --key CornerRadius 0
  run kwriteconfig6 --file kwinrc --group "$G" --key BlurStrength 7
  run kwriteconfig6 --file kwinrc --group Plugins --key blurEnabled false
  run kwriteconfig6 --file kwinrc --group Plugins --key better_blur_dxEnabled true
  if [ "$HOME" = "$(getent passwd "$(id -un)" | cut -d: -f6)" ]; then
    run qdbus-qt6 org.kde.KWin /Effects org.kde.kwin.Effects.unloadEffect blur >/dev/null 2>&1 || true
    run qdbus-qt6 org.kde.KWin /Effects org.kde.kwin.Effects.loadEffect better_blur_dx >/dev/null 2>&1 || warn "blur effect did not load (KWin version mismatch? run: sudo dnf upgrade, then log out and in)"
  fi
else
  warn "Better Blur DX not installed: Ghostty and rofi are see-through but not blurred"
fi
# Window effects: Magic Lamp when minimising (replaces Squash), wobbly windows when dragging
run kwriteconfig6 --file kwinrc --group Plugins --key squashEnabled false
run kwriteconfig6 --file kwinrc --group Plugins --key magiclampEnabled true
run kwriteconfig6 --file kwinrc --group Plugins --key wobblywindowsEnabled true
if [ "$HOME" = "$(getent passwd "$(id -un)" | cut -d: -f6)" ]; then
  run qdbus-qt6 org.kde.KWin /Effects org.kde.kwin.Effects.unloadEffect squash >/dev/null 2>&1 || true
  for e in magiclamp wobblywindows; do run qdbus-qt6 org.kde.KWin /Effects org.kde.kwin.Effects.loadEffect "$e" >/dev/null 2>&1 || true; done
fi
