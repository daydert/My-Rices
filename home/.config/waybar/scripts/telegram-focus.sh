#!/bin/sh

if pgrep -x Telegram >/dev/null 2>&1; then
  swaymsg '[app_id="org.telegram.desktop"] focus' >/dev/null 2>&1
else
  Telegram >/dev/null 2>&1 &
fi
