#!/usr/bin/env bash
# kde-dotfiles installer. See README.md.
set -euo pipefail
cd "$(dirname "$0")"
export DRY=0 NO_RESTART=0 STAMP="$(date +%Y%m%d-%H%M%S)" ONLY=""
usage() { cat <<U
Usage: ./install.sh [--only <module>] [--skip <module>] [--dry-run] [--no-restart]
Modules: $(ls modules | sed 's/\.sh$//' | tr '\n' ' ')
U
}
SKIP=""
while [ $# -gt 0 ]; do case "$1" in
  --dry-run) DRY=1;; --no-restart) NO_RESTART=1;;
  --only) ONLY="$2"; shift;; --skip) SKIP="$SKIP $2"; shift;;
  -h|--help) usage; exit 0;; *) usage; exit 1;; esac; shift; done
export DRY NO_RESTART STAMP
source lib/common.sh
[ "$DRY" = 1 ] && log "Dry run: nothing will be changed"
for m in modules/*.sh; do
  n="$(basename "$m" .sh)"
  [ -n "$ONLY" ] && [[ "$n" != *"$ONLY"* ]] && continue
  [[ " $SKIP " == *" $n "* || " $SKIP " == *" ${n#*-} "* ]] && { log "Skipping $n"; continue; }
  log "Module: $n"; bash "$m"
done
log "Done. Backups of replaced files: $BACKUP"
[ "$NO_RESTART" = 1 ] || log "If the panels look wrong, log out and back in once."
