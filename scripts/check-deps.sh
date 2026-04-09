#!/usr/bin/env bash
set -euo pipefail

REQUIRED=(
  sway
  swaybg
  waybar
  rofi
  alacritty
  fastfetch
  mako
  cliphist
  wl-copy
  grim
  slurp
  brightnessctl
  nmcli
  jq
  nvim
  git
  make
  cc
  tree-sitter
)

OPTIONAL=(
  firefox
  Telegram
  gopls
)

MISSING=0

printf 'required:\n'
for CMD in "${REQUIRED[@]}"; do
  if command -v "$CMD" >/dev/null 2>&1; then
    printf '  ok  %s\n' "$CMD"
  else
    printf '  miss %s\n' "$CMD"
    MISSING=1
  fi
done

printf '\noptional:\n'
for CMD in "${OPTIONAL[@]}"; do
  if command -v "$CMD" >/dev/null 2>&1; then
    printf '  ok  %s\n' "$CMD"
  else
    printf '  skip %s\n' "$CMD"
  fi
done

exit "$MISSING"
