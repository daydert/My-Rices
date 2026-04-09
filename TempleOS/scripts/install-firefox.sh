#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_DIR="$ROOT_DIR/extras/firefox"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/my-rices"
BACKUP_DIR="$STATE_DIR/backups/firefox-$(date +%Y%m%d-%H%M%S)"
PROFILES_INI="$HOME/.mozilla/firefox/profiles.ini"

if [ ! -f "$PROFILES_INI" ]; then
  printf 'profiles.ini not found in %s\n' "$PROFILES_INI" >&2
  exit 1
fi

PROFILE_REL="$(
  awk -F= '
    BEGIN { in_profile=0; path=""; is_default=0 }
    /^\[Profile[0-9]+\]/ {
      if (in_profile && is_default && path != "") {
        print path
        exit
      }
      in_profile=1
      path=""
      is_default=0
      next
    }
    /^\[/ {
      if (in_profile && is_default && path != "") {
        print path
        exit
      }
      in_profile=0
      next
    }
    in_profile && $1=="Path" { path=$2 }
    in_profile && $1=="Default" && $2=="1" { is_default=1 }
    END {
      if (in_profile && is_default && path != "") {
        print path
      }
    }
  ' "$PROFILES_INI"
)"

if [ -z "$PROFILE_REL" ]; then
  PROFILE_REL="$(awk -F= '/^\[Profile[0-9]+\]/{seen=1} seen && $1=="Path"{print $2; exit}' "$PROFILES_INI")"
fi

if [ -z "$PROFILE_REL" ]; then
  printf 'could not resolve a Firefox profile from %s\n' "$PROFILES_INI" >&2
  exit 1
fi

case "$PROFILE_REL" in
  /*) PROFILE_DIR="$PROFILE_REL" ;;
  *) PROFILE_DIR="$HOME/.mozilla/firefox/$PROFILE_REL" ;;
esac

mkdir -p "$PROFILE_DIR/chrome" "$BACKUP_DIR/chrome"

for REL in user.js chrome/userChrome.css chrome/userContent.css; do
  SRC_FILE="$SRC_DIR/$REL"
  DST_FILE="$PROFILE_DIR/$REL"
  mkdir -p "$(dirname "$DST_FILE")" "$(dirname "$BACKUP_DIR/$REL")"
  if [ -e "$DST_FILE" ] || [ -L "$DST_FILE" ]; then
    cp -a "$DST_FILE" "$BACKUP_DIR/$REL"
  fi
  install -m "$(stat -c '%a' "$SRC_FILE")" "$SRC_FILE" "$DST_FILE"
done

printf 'firefox theme installed into %s\n' "$PROFILE_DIR"
printf 'backup saved to %s\n' "$BACKUP_DIR"
