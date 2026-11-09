#!/bin/sh
# Google Play only. ZIP files are opt-in: add --archives.
set -eu
cd "$(dirname "$0")/.."
artwork_temp=$(mktemp -d "${TMPDIR:-/private/tmp}/senfy-google-play.XXXXXX")
trap 'rm -rf "$artwork_temp"' EXIT HUP INT TERM
cat tool/google_play_screen.swift tool/export_google_play_artwork.swift > "$artwork_temp/main.swift"
swift -module-cache-path /private/tmp/senfy-store-swift-cache "$artwork_temp/main.swift"
python3 tool/package_store_artwork.py "$@"
python3 tool/store_catalog.py
