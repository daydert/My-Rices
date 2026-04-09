#!/bin/sh

percent="$(brightnessctl -m 2>/dev/null | awk -F, '{gsub("%","",$4); print $4}')"

if [ -z "$percent" ]; then
  printf '{"text":" Br ? ","tooltip":"Brightness unavailable","class":"disconnected"}\n'
  exit 0
fi

class="normal"
if [ "$percent" -lt 25 ] 2>/dev/null; then
  class="warning"
fi

printf '{"text":" Br %s ","tooltip":"Screen brightness: %s%%","class":"%s"}\n' "$percent" "$percent" "$class"
