#!/bin/sh

if pgrep -x Telegram >/dev/null 2>&1; then
  printf '{"text":" ✉ ","tooltip":"Telegram is running","class":"active"}\n'
else
  printf '{"text":" ✉ ","tooltip":"Launch Telegram","class":"inactive"}\n'
fi
