#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
pk=(papirus-icon-theme chafa ImageMagick fastfetch python3-pillow ghostty rofi btop eza bat git-delta lazygit cava rofimoji wl-clipboard qalculate)
missing=(); for p in "${pk[@]}"; do rpm -q "$p" >/dev/null 2>&1 || missing+=("$p"); done
if [ ${#missing[@]} -eq 0 ]; then log "Packages already installed"
elif have dnf; then log "Installing: ${missing[*]} (sudo password may be asked)"; run sudo dnf install -y --refresh "${missing[@]}" || warn "dnf failed; install manually: ${missing[*]}"
else warn "Not Fedora. Install yourself: ${missing[*]}"; fi
# Blur behind Ghostty and rofi: Better Blur DX (KWin effect, Fedora COPR). Must match the running KWin version.
if have dnf && ! rpm -q kwin-effects-better-blur-dx >/dev/null 2>&1; then
  log "Installing Better Blur DX (COPR infinality/kwin-effects-better-blur-dx)"
  { run sudo dnf copr enable -y infinality/kwin-effects-better-blur-dx && run sudo dnf install -y kwin-effects-better-blur-dx; } || warn "blur effect not installed; Ghostty and rofi stay unblurred"
fi
# Not in Fedora repos: install these yourself if missing
have starship || warn "starship missing: curl -sS https://starship.rs/install.sh | sh"
have yazi || warn "yazi missing: sudo dnf copr enable lihaohong/yazi && sudo dnf install yazi"
