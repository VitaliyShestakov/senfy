#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
artwork_temp=$(mktemp -d "${TMPDIR:-/private/tmp}/senfy-app-store.XXXXXX")
trap 'rm -rf "$artwork_temp"' EXIT HUP INT TERM
cat tool/app_store_screen.swift tool/export_app_store_artwork.swift > "$artwork_temp/main.swift"
swift -module-cache-path /private/tmp/senfy-store-swift-cache "$artwork_temp/main.swift" "$@"
python3 tool/store_catalog.py
