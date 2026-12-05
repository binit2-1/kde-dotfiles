#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
# Catppuccin Mocha for terminal tools: Starship prompt, bat, delta (git diffs), lazygit, yazi.
put "$REPO/files/config/starship.toml" "$HOME/.config/starship.toml"
put "$REPO/files/config/bat/config" "$HOME/.config/bat/config"
put "$REPO/files/config/lazygit/config.yml" "$HOME/.config/lazygit/config.yml"
put "$REPO/files/config/yazi/theme.toml" "$HOME/.config/yazi/theme.toml"
putdir "$REPO/files/config/yazi/flavors/catppuccin-mocha.yazi" "$HOME/.config/yazi/flavors/catppuccin-mocha.yazi"
if have delta; then
  backup "$HOME/.gitconfig"
  run git config --global core.pager delta
  run git config --global interactive.diffFilter "delta --color-only"
  run git config --global delta.navigate true
  run git config --global delta.line-numbers true
  run git config --global delta.syntax-theme "Catppuccin Mocha"
  run git config --global merge.conflictStyle zdiff3
else warn "delta not installed: git diffs stay plain"; fi
# cava (audio visualiser) in Catppuccin, and pipes.sh (terminal screensaver, MIT, github.com/pipeseroni/pipes.sh)
put "$REPO/files/config/cava/config" "$HOME/.config/cava/config"
put "$REPO/files/bin/pipes.sh" "$HOME/.local/bin/pipes.sh" 755
# Obsidian: Catppuccin theme (Mocha, mauve) and Iosevka in every vault. Skipped while Obsidian is open.
if [ -f "$HOME/.config/obsidian/obsidian.json" ]; then
  if pgrep -x obsidian >/dev/null; then warn "Obsidian is open: close it and run ./install.sh --only cli-themes to theme it"
  elif [ "$DRY" = 1 ]; then log "would theme Obsidian vaults"
  else python3 -I "$REPO/files/bin/obsidian-catppuccin" "$REPO/files/obsidian"; fi
fi
# Herdr (desktop app): Catppuccin Mocha theme with mauve accent, Iosevka for terminals and panels
if [ -d "$HOME/.config/herdr-app" ]; then
  put "$REPO/files/herdr/catppuccin-mocha.json" "$HOME/.config/herdr-app/themes/catppuccin-mocha.json"
  if [ "$DRY" = 1 ]; then log "would set Herdr theme and font"
  else python3 -I - "$HOME/.config/herdr-app/settings.json" <<"PY"
import json, os, sys
p = sys.argv[1]
s = json.load(open(p)) if os.path.exists(p) else {}
s.update({"theme": "catppuccin-mocha", "font": "Iosevka", "ui_font": "Iosevka"})
json.dump(s, open(p, "w"), indent=2)
PY
  fi
fi
