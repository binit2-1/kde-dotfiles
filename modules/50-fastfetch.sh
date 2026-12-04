#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
for b in fastfetch fastfetch-art; do put "$REPO/files/bin/$b" "$HOME/.local/bin/$b" 755; done
put "$REPO/files/config/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
# Logo images: anything dropped in this folder joins the random shuffle
run mkdir -p "$HOME/Downloads/Assets/kde"
for f in "$REPO"/assets/kde/*; do [ -e "$HOME/Downloads/Assets/kde/$(basename "$f")" ] || run cp "$f" "$HOME/Downloads/Assets/kde/"; done
run "$HOME/.local/bin/fastfetch-art" --all >/dev/null 2>&1 || warn "logo cache build skipped"
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) warn "Add ~/.local/bin to your PATH";; esac
