#!/bin/sh

device="$(nmcli -t -f DEVICE,TYPE dev status 2>/dev/null | awk -F: '$2=="wifi"{print $1; exit}')"

if [ -z "$device" ]; then
  printf '{"text":" Wi -- ","tooltip":"No Wi-Fi device found","class":"disconnected"}\n'
  exit 0
fi

connection="$(nmcli -t -f GENERAL.CONNECTION dev show "$device" 2>/dev/null | head -n1 | cut -d: -f2-)"
state="$(nmcli -t -f GENERAL.STATE dev show "$device" 2>/dev/null | head -n1 | cut -d: -f2-)"
signal="$(nmcli -t -f IN-USE,SIGNAL dev wifi list 2>/dev/null | awk -F: '$1=="*" {print $2; exit}')"

if [ -n "$connection" ] && [ "$connection" != "--" ] && printf '%s' "$state" | grep -qi 'connected'; then
  signal="${signal:-?}"
  class="connected"
  tooltip="SSID: $connection\nSignal: $signal%"
  if [ "$signal" -lt 35 ] 2>/dev/null; then
    class="warning"
  fi
  printf '{"text":" Wi %s ","tooltip":"%s","class":"%s"}\n' "$signal" "$tooltip" "$class"
  exit 0
fi

printf '{"text":" Wi -- ","tooltip":"Wi-Fi disconnected","class":"disconnected"}\n'
