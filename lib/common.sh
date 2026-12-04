#!/usr/bin/env bash
# Shared helpers. Sourced by install.sh and every module.
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STAMP="${STAMP:-$(date +%Y%m%d-%H%M%S)}"
BACKUP="$HOME/.kde-dotfiles-backup/$STAMP"
DRY="${DRY:-0}"; NO_RESTART="${NO_RESTART:-0}"

log()  { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!!\033[0m  %s\n' "$*" >&2; }
run()  { if [ "$DRY" = 1 ]; then echo "   [dry-run] $*"; else "$@"; fi; }
have() { command -v "$1" >/dev/null 2>&1; }

# backup <path>: copy an existing file/dir into the backup folder (once per run)
backup() {
  [ -e "$1" ] || [ -L "$1" ] || return 0
  local dest="$BACKUP/${1#/}"
  [ -e "$dest" ] && return 0
  run mkdir -p "$(dirname "$dest")"; run cp -a "$1" "$dest"
}

# put <src> <dest> [mode]: install one file, backing up what it replaces. No-op if identical.
put() {
  [ -f "$2" ] && cmp -s "$1" "$2" && return 0
  backup "$2"; run mkdir -p "$(dirname "$2")"; run install -m "${3:-644}" "$1" "$2"
}

# putdir <src> <dest>: sync a folder (backs up the old one first)
putdir() {
  if [ -d "$2" ] && diff -rq "$1" "$2" >/dev/null 2>&1; then return 0; fi
  backup "$2"; run mkdir -p "$2"; run cp -a "$1/." "$2/"
}

# template <src> <dest>: replace @HOME@ with $HOME
template() {
  local tmp; tmp="$(mktemp)"; sed "s|@HOME@|$HOME|g" "$1" > "$tmp"
  put "$tmp" "$2"; rm -f "$tmp"
}

plasma_stop()  { [ "$NO_RESTART" = 1 ] || ! pgrep -x plasmashell >/dev/null || { log "Stopping plasmashell"; run kquitapp6 plasmashell || true; sleep 2; }; }
plasma_start() { [ "$NO_RESTART" = 1 ] || { log "Starting plasmashell"; [ "$DRY" = 1 ] || (kstart plasmashell >/dev/null 2>&1 &); }; }
