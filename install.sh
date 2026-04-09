#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$ROOT_DIR/home"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/my-rices"
BACKUP_DIR="$STATE_DIR/backups/templeos-$(date +%Y%m%d-%H%M%S)"
BACKED_UP=0

mkdir -p "$STATE_DIR" "$BACKUP_DIR"

while IFS= read -r -d '' SRC_FILE; do
  REL_PATH="${SRC_FILE#"$SRC_DIR/"}"
  DST_FILE="$HOME/$REL_PATH"
  DST_DIR="$(dirname "$DST_FILE")"
  BACKUP_FILE="$BACKUP_DIR/$REL_PATH"

  mkdir -p "$DST_DIR" "$(dirname "$BACKUP_FILE")"

  if [ -e "$DST_FILE" ] || [ -L "$DST_FILE" ]; then
    cp -a "$DST_FILE" "$BACKUP_FILE"
    BACKED_UP=1
  fi

  if grep -Iq . "$SRC_FILE" 2>/dev/null; then
    TMP_FILE="$(mktemp)"
    sed "s|__HOME__|$HOME|g" "$SRC_FILE" > "$TMP_FILE"
    install -m "$(stat -c '%a' "$SRC_FILE")" "$TMP_FILE" "$DST_FILE"
    rm -f "$TMP_FILE"
  else
    install -m "$(stat -c '%a' "$SRC_FILE")" "$SRC_FILE" "$DST_FILE"
  fi
done < <(find "$SRC_DIR" -type f -print0)

if [ "$BACKED_UP" -eq 0 ]; then
  rm -rf "$BACKUP_DIR"
fi

printf 'installed templeos rice into %s\n' "$HOME"
if [ "$BACKED_UP" -eq 1 ]; then
  printf 'backup saved to %s\n' "$BACKUP_DIR"
fi
