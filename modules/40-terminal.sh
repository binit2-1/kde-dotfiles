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
# Move windows with Alt+left-drag, resize with Alt+right-drag (Ghostty has no title bar)
run kwriteconfig6 --file kwinrc --group MouseBindings --key CommandAllKey Alt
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
