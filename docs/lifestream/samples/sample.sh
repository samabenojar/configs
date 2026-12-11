#!/usr/bin/env bash
# Back up a directory and prune old archives.
set -euo pipefail

SRC="${1:-$HOME/projects}"
DEST="${BACKUP_DEST:-/var/backups}"
KEEP=7
STAMP="$(date +%Y%m%d-%H%M%S)"

log() {
  printf '[%s] %s\n' "$(date +%T)" "$*"
}

if [[ ! -d "$SRC" ]]; then
  log "source not found: $SRC"
  exit 1
fi

mkdir -p "$DEST"
ARCHIVE="$DEST/backup-$STAMP.tar.gz"

log "archiving $SRC to $ARCHIVE"
tar -czf "$ARCHIVE" -C "$(dirname "$SRC")" "$(basename "$SRC")"

count=0
for old in $(ls -1t "$DEST"/backup-*.tar.gz); do
  count=$((count + 1))
  if [ "$count" -gt "$KEEP" ]; then
    log "removing $old"
    rm -f "$old"
  fi
done

log "done"
