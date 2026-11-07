#!/bin/sh
set -eu

artwork_root=${1:-store/graphics}
artwork_temp=$(mktemp -d "${TMPDIR:-/private/tmp}/senfy-store-artwork.XXXXXX")
trap 'rm -rf "$artwork_temp"' EXIT HUP INT TERM

for artwork_locale in ru-RU en-US; do
  for artwork_platform in app_store google_play; do
    case "$artwork_platform" in
      app_store)
        artwork_width=1206
        artwork_height=2622
        ;;
      google_play)
        artwork_width=1080
        artwork_height=2160
        ;;
    esac

    artwork_source="$artwork_root/$artwork_locale/panorama.png"
    artwork_destination="$artwork_root/$artwork_locale/$artwork_platform"
    mkdir -p "$artwork_destination"
    artwork_panorama="$artwork_temp/$artwork_locale-$artwork_platform.png"
    case "$artwork_platform" in
      app_store)
        sips --resampleHeightWidth "$artwork_height" "$((artwork_width * 4))" \
          "$artwork_source" --out "$artwork_panorama" >/dev/null
        ;;
      google_play)
        sips --resampleWidth "$((artwork_width * 4))" \
          "$artwork_source" --out "$artwork_panorama" >/dev/null
        ;;
    esac

    swift -module-cache-path /private/tmp/senfy-store-swift-cache \
      tool/slice_store_panorama.swift "$artwork_panorama" \
      "$artwork_destination" "$artwork_height"
  done
done

python3 tool/package_store_artwork.py "$artwork_root"

printf '%s\n' 'Exported 16 cards from the two approved panoramas'
