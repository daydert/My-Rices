#!/bin/sh

layout="$(
  swaymsg -t get_inputs 2>/dev/null | jq -r '
    [.[] | select(.type == "keyboard" and (.xkb_active_layout_name? != null))][0].xkb_active_layout_name // "Unknown"
  '
)"

case "$layout" in
  "English (US)") short="US" ;;
  "Russian") short="RU" ;;
  *) short="$(printf '%s' "$layout" | cut -c1-2 | tr '[:lower:]' '[:upper:]')" ;;
esac

printf '{"text":" %s ","tooltip":"Current layout: %s"}\n' "$short" "$layout"
