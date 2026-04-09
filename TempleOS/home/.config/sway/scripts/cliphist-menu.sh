#!/bin/sh

selection="$(cliphist list | rofi -dmenu -i -p 'Clipboard')"

[ -n "$selection" ] || exit 0

printf '%s' "$selection" | cliphist decode | wl-copy
