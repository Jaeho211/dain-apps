#!/bin/sh
# design/app-icon.svg -> public/icons/*.png (requires rsvg-convert from librsvg)
set -eu
cd "$(dirname "$0")/.."
src=design/app-icon.svg
out=public/icons
bg='<rect width="512" height="512" fill="#292b25"/>'
mkdir -p "$out"

# iOS rounds the corners itself and needs an opaque square.
rsvg-convert -w 180 "$src" -o "$out/apple-touch-icon.png"

for size in 192 512; do
  # Shown as is: rounded corners.
  sed "s|$bg|<rect width=\"512\" height=\"512\" rx=\"112\" fill=\"#292b25\"/>|" "$src" |
    rsvg-convert -w "$size" -o "$out/icon-$size.png"
  # Cropped by Android: full bleed, artwork at 90%.
  sed -e "s|$bg|$bg<g transform=\"translate(25.6 25.6) scale(.9)\">|" -e 's|</svg>|</g></svg>|' "$src" |
    rsvg-convert -w "$size" -o "$out/icon-maskable-$size.png"
done
