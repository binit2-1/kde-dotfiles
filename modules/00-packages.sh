#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
pk=(papirus-icon-theme chafa ImageMagick fastfetch python3-pillow ghostty rofi btop eza)
missing=(); for p in "${pk[@]}"; do rpm -q "$p" >/dev/null 2>&1 || missing+=("$p"); done
[ ${#missing[@]} -eq 0 ] && { log "Packages already installed"; exit 0; }
if have dnf; then log "Installing: ${missing[*]} (sudo password may be asked)"; run sudo dnf install -y --refresh "${missing[@]}" || warn "dnf failed; install manually: ${missing[*]}"
else warn "Not Fedora. Install yourself: ${missing[*]}"; fi
