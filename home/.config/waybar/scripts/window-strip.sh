#!/bin/bash

tree="$(swaymsg -t get_tree 2>/dev/null)" || exit 0

mapfile -t entries < <(
  printf '%s' "$tree" | jq -r '
    .. | objects
    | select(.type? == "con" and .pid? != null)
    | [(.app_id // .window_properties.class // "app"), (.name // "window")]
    | @tsv
  '
)

if [ "${#entries[@]}" -eq 0 ]; then
  jq -cn '{"text":" NO APPS ","tooltip":"No application windows detected","class":"inactive"}'
  exit 0
fi

declare -A seen
declare -a apps
tooltip=""

for entry in "${entries[@]}"; do
  IFS=$'\t' read -r app title <<< "$entry"
  key="$app|$title"
  if [ -n "${seen[$key]}" ]; then
    continue
  fi
  seen[$key]=1

  case "$app" in
    Alacritty) short="TRM" ;;
    firefox) short="FOX" ;;
    org.telegram.desktop) continue ;;
    code|Code|code-oss|Code - OSS|codium|VSCodium|antigravity) short="COD" ;;
    app) continue ;;
    discord) short="CHAT" ;;
    Chromium|chromium|google-chrome|Google-chrome) short="WEB" ;;
    *) short="$(printf '%s' "$app" | tr '[:lower:]' '[:upper:]' | cut -c1-3)" ;;
  esac

  apps+=("$short")
  tooltip+="$short - $title"$'\n'
done

if [ "${#apps[@]}" -eq 0 ]; then
  jq -cn '{"text":" NO APPS ","tooltip":"No application windows detected","class":"inactive"}'
  exit 0
fi

display_count="${#apps[@]}"
if [ "$display_count" -gt 4 ]; then
  display="${apps[0]} ${apps[1]} ${apps[2]} ${apps[3]} +$((display_count - 4))"
else
  display="${apps[*]}"
fi

tooltip="${tooltip%$'\n'}"

jq -cn --arg text " $display " --arg tooltip "$tooltip" --arg class "active" \
  '{"text":$text,"tooltip":$tooltip,"class":$class}'
