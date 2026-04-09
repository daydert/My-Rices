#!/bin/sh

count="$(cliphist list 2>/dev/null | wc -l | tr -d ' ')"

if [ -z "$count" ] || [ "$count" = "0" ]; then
  printf '{"text":" Cp 0 ","tooltip":"Clipboard history is empty","class":"empty"}\n'
  exit 0
fi

printf '{"text":" Cp %s ","tooltip":"%s items in clipboard history"}\n' "$count" "$count"
