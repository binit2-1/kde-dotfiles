#!/usr/bin/env bash
source "$(dirname "$0")/../lib/common.sh"
put "$REPO/files/bin/sort-downloads" "$HOME/.local/bin/sort-downloads" 755
for u in sort-downloads.service sort-downloads.timer; do put "$REPO/files/systemd/$u" "$HOME/.config/systemd/user/$u"; done
run systemctl --user daemon-reload
run systemctl --user enable --now sort-downloads.timer || warn "could not enable timer (no user session?)"
