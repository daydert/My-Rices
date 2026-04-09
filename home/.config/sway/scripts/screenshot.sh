#!/bin/sh

set -eu

mode="${1:-full}"

if command -v xdg-user-dir >/dev/null 2>&1; then
    pictures_dir="$(xdg-user-dir PICTURES 2>/dev/null || printf '%s\n' "$HOME/Pictures")"
else
    pictures_dir="$HOME/Pictures"
fi

mkdir -p "$pictures_dir"
file="$pictures_dir/$(date +%Y-%m-%d_%H-%M-%S).png"
rundir="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
clipboard_unit="sway-screenshot-clipboard"

case "$mode" in
    region)
        geometry="$(slurp)" || exit 0
        grim -g "$geometry" "$file"
        ;;
    full)
        grim "$file"
        ;;
    *)
        printf 'usage: %s [full|region]\n' "$0" >&2
        exit 2
        ;;
esac

if command -v systemd-run >/dev/null 2>&1; then
    systemctl --user stop "$clipboard_unit.service" >/dev/null 2>&1 || true

    if systemd-run --user --quiet --unit="$clipboard_unit" --collect \
        -p 'TemporaryFileSystem=/tmp:rw,size=128M,mode=1777' \
        -E WAYLAND_DISPLAY="${WAYLAND_DISPLAY:-}" \
        -E XDG_RUNTIME_DIR="$rundir" \
        -E SWAYSOCK="${SWAYSOCK:-}" \
        /bin/sh -lc 'wl-copy --foreground --type image/png < "$1"' sh "$file"
    then
        sleep 0.2
        if systemctl --user is-active --quiet "$clipboard_unit.service"; then
            status="Copied to clipboard"
        else
            status="Clipboard copy failed; inspect user journal for $clipboard_unit.service"
        fi
    else
        status="Clipboard copy failed; systemd-run could not start wl-copy"
    fi
elif wl-copy --type image/png < "$file" 2>/dev/null; then
    status="Copied to clipboard"
else
    status="Clipboard copy failed; clean /tmp or reduce user quota usage"
fi

if command -v notify-send >/dev/null 2>&1; then
    notify-send "Screenshot saved" "$file
$status"
fi
