#!/bin/sh
# SUNNY Sakura Nocturne — GTKLock launcher
# Blurs the wallpaper configured in config.ini rather than capturing the desktop.

set -u

# Wallpaper blur: 0 = sharp, 0.8 = light (default), 3 = very soft.
BLUR=2

cfg="$HOME/.config/gtklock"
wall="$HOME/Pictures/wallhaven-ogv997.jpg"

# Avoid starting a second locker if one is already running.
if command -v pgrep >/dev/null 2>&1 && pgrep -x gtklock >/dev/null 2>&1; then
    exit 0
fi

# Keep the normal GTKLock configuration as the safe fallback.
if [ ! -f "$cfg/config.ini" ]; then
    echo "gtklock: missing $cfg/config.ini" >&2
    exit 1
fi

if [ ! -f "$wall" ]; then
    echo "gtklock: wallpaper not found at $wall; starting with config.ini background" >&2
    exec gtklock -c "$cfg/config.ini" "$@"
fi

runtime_dir="${XDG_RUNTIME_DIR:-/tmp}"
tmp_dir=$(mktemp -d "$runtime_dir/gtklock-sakura.XXXXXX") || exec gtklock -c "$cfg/config.ini" "$@"
trap 'rm -rf "$tmp_dir"' EXIT HUP INT TERM
blurred="$tmp_dir/sakura-background.png"

# ImageMagick 7 uses `magick`; ImageMagick 6 uses `convert`.
if command -v magick >/dev/null 2>&1; then
    im="$(command -v magick)"
elif command -v convert >/dev/null 2>&1; then
    im="$(command -v convert)"
else
    echo "gtklock: ImageMagick not found; using the wallpaper without extra blur" >&2
    gtklock -c "$cfg/config.ini" "$@"
    exit $?
fi

# Fill 1920x1080, then blur on a quarter-size copy (soft and cheap) and give it
# a light plum-to-pink grade. The wallpaper stays recognisable underneath.
if "$im" "$wall" -resize '1920x1080^' -gravity center -extent 1920x1080 \
    -resize 25% -blur "0x$BLUR" -modulate 100,112 \
    \( -size 270x480 gradient:'#F19ABD-#392536' -rotate -90 \) \
    -compose softlight -composite -resize 1920x1080\! "$blurred"; then
    gtklock -c "$cfg/config.ini" -b "$blurred" "$@"
    exit $?
fi

echo "gtklock: wallpaper blur failed; starting with config.ini background" >&2
gtklock -c "$cfg/config.ini" "$@"
exit $?
