#!/usr/bin/env bash
# Regenerate desktop icon formats from the Pelican-owned launcher PNG.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE="$ROOT/assets/pelican-app-icons/pelican-launcher.png"
DIR="$ROOT/assets/app-icon"
ID="io.github.myominnoo.pelican-launcher"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

resize() {
  local size="$1" out="$2"
  if command -v sips >/dev/null; then
    sips -z "$size" "$size" "$SOURCE" --out "$out" >/dev/null
  elif command -v magick >/dev/null; then
    magick "$SOURCE" -resize "${size}x${size}" "$out"
  else
    echo "error: icon generation needs sips (macOS) or ImageMagick" >&2
    exit 1
  fi
}

for size in 16 20 24 32 40 48 64 128 256 512 1024; do
  resize "$size" "$TMP/icon-$size.png"
done

cp "$TMP/icon-1024.png" "$DIR/pelican-launcher-1024.png"
for size in 16 24 32 48 64 128 256 512; do
  mkdir -p "$DIR/hicolor/${size}x${size}/apps"
  cp "$TMP/icon-$size.png" "$DIR/hicolor/${size}x${size}/apps/$ID.png"
done

(cd "$ROOT" && cargo run -q -p xtask -- ico "$DIR/pelican-launcher.ico" \
  "$TMP/icon-16.png" "$TMP/icon-20.png" "$TMP/icon-24.png" "$TMP/icon-32.png" \
  "$TMP/icon-40.png" "$TMP/icon-48.png" "$TMP/icon-64.png" "$TMP/icon-128.png" "$TMP/icon-256.png")
(cd "$ROOT" && cargo run -q -p xtask -- icns "$DIR/pelican-launcher.icns" \
  "$TMP/icon-16.png" "$TMP/icon-32.png" "$TMP/icon-64.png" "$TMP/icon-128.png" \
  "$TMP/icon-256.png" "$TMP/icon-512.png" "$TMP/icon-1024.png")

echo "Pelican icons written to $DIR"
