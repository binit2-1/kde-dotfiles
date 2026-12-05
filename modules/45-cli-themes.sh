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
# spotatui: Spotify (Premium) + YouTube music player in the terminal, Catppuccin mauve theme.
# Downloads the official release binary (checksum checked) if it is missing. YouTube needs yt-dlp.
if ! have spotatui && [ ! -x "$HOME/.local/bin/spotatui" ]; then
  if [ "$DRY" = 1 ]; then log "would download spotatui"
  else
    t="$(mktemp -d)"; u=https://github.com/LargeModGames/spotatui/releases/latest/download/spotatui-linux-x86_64.tar.gz
    if curl -fsSL -o "$t/s.tgz" "$u" && curl -fsSL -o "$t/s.sha" "$u.sha256" \
       && [ "$(cut -d" " -f1 "$t/s.sha")" = "$(sha256sum "$t/s.tgz" | cut -d" " -f1)" ]; then
      tar xzf "$t/s.tgz" -C "$t" spotatui && install -m 755 "$t/spotatui" "$HOME/.local/bin/spotatui" && log "spotatui installed"
    else warn "spotatui download or checksum failed; skipped"; fi
    rm -rf "$t"
  fi
fi
put "$REPO/files/config/spotatui/config.yml" "$HOME/.config/spotatui/config.yml" 600
template "$REPO/files/applications/spotatui.desktop.tmpl" "$HOME/.local/share/applications/spotatui.desktop"
have yt-dlp || warn "spotatui's YouTube source needs yt-dlp (sudo dnf install yt-dlp)"
