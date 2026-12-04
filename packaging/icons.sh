#!/usr/bin/env bash
# Regenerate every app and tray icon from the StudioCraft mark in assets/brand/.
#
# - App icon (Dock, taskbar, Start menu, Linux menus, installers): the colour mark.
# - Tray: the black mark as the macOS menu-bar template; the colour mark on Windows, Linux and BSD.
# - Developer Build card: the dark nightly mark.
#
# Needs: resvg (brew install resvg / cargo install resvg). The .ico and .icns are packed by
# `cargo xtask ico` / `cargo xtask icns`, so this runs on any OS. The outputs are committed, so
# packaging (and the Rust build, which include_bytes!s some of them) never needs these tools.
#
#   packaging/icons.sh
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIR="$ROOT/assets/app-icon"
BRAND="$ROOT/assets/brand"
SVG="$BRAND/studiocraft-mark.svg"
ID="io.github.erdemyesiltas.studiocraft"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

command -v resvg >/dev/null || { echo "error: resvg not found (brew install resvg)" >&2; exit 1; }

# macOS icons get more transparent margin (Apple's 824/1024 icon grid) by widening the view box
# around the mark; everything else uses the file as is.
BOX='viewBox="0 0 128 128"'
grep -q "$BOX" "$SVG" || { echo "error: expected $BOX in $SVG" >&2; exit 1; }
MAC="$TMP/mac.svg"
sed "s/$BOX/viewBox=\"-14 -14 156 156\"/" "$SVG" >"$MAC"
FLAT="$SVG"

render() {
  local src="$1" size="$2" out="$3"
  resvg -w "$size" -h "$size" "$src" "$out" </dev/null
}

render "$MAC" 1024 "$DIR/studiocraft-1024.png"

# Linux hicolor theme.
for s in 16 24 32 48 64 128 256 512; do
  mkdir -p "$DIR/hicolor/${s}x${s}/apps"
  render "$FLAT" "$s" "$DIR/hicolor/${s}x${s}/apps/$ID.png"
done
mkdir -p "$DIR/hicolor/scalable/apps"
cp "$SVG" "$DIR/hicolor/scalable/apps/$ID.svg"
cp "$SVG" "$DIR/studiocraft.svg"

# Windows .ico.
ICO_PNGS=()
for s in 16 20 24 32 40 48 64 128 256; do
  render "$FLAT" "$s" "$TMP/ico-$s.png"
  ICO_PNGS+=("$TMP/ico-$s.png")
done
(cd "$ROOT" && cargo run -q -p xtask -- ico "$DIR/studiocraft.ico" "${ICO_PNGS[@]}")

# macOS .icns.
ICNS_PNGS=()
for s in 16 32 64 128 256 512 1024; do
  render "$MAC" "$s" "$TMP/icns-$s.png"
  ICNS_PNGS+=("$TMP/icns-$s.png")
done
(cd "$ROOT" && cargo run -q -p xtask -- icns "$DIR/studiocraft.icns" "${ICNS_PNGS[@]}")

# Tray icons: the black mark is the macOS menu-bar template (44 px = 22 pt @2x; macOS tints it);
# the colour one is for the Windows notification area and Linux/BSD status notifiers.
render "$BRAND/studiocraft-mark-black.svg" 44 "$BRAND/studiocraft-mark-black-44.png"
render "$BRAND/studiocraft-mark.svg" 64 "$BRAND/studiocraft-mark-64.png"
render "$BRAND/studiocraft-mark-nightly.svg" 256 "$BRAND/studiocraft-nightly.png"
resvg -w 480 "$BRAND/studiocraft-logo-white.svg" "$BRAND/studiocraft-logo-white.png" </dev/null
echo "icons written to $DIR"
