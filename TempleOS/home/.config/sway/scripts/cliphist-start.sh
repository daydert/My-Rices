#!/bin/sh

pkill -f "wl-paste --type text --watch cliphist store" 2>/dev/null
pkill -f "wl-paste --type image --watch cliphist store" 2>/dev/null

wl-paste --type text --watch cliphist store >/dev/null 2>&1 &
wl-paste --type image --watch cliphist store >/dev/null 2>&1 &
