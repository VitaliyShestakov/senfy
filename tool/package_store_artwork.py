"""Package only the approved store artwork and its four-image uploads."""

from __future__ import annotations

import hashlib
import json
import struct
import sys
import zipfile
from pathlib import Path


LOCALES = ("ru-RU", "en-US")
FORMATS = {"app_store": (1206, 2622), "google_play": (1080, 2160)}
SCENES = (
    ("01-overview.png", "overview"),
    ("02-new-expense.png", "new_transaction"),
    ("03-history.png", "history"),
    ("04-settings.png", "settings"),
)


def png_properties(path: Path) -> dict[str, int | bool]:
    width = 0
    height = 0
    alpha = False
    with path.open("rb") as stream:
        if stream.read(8) != b"\x89PNG\r\n\x1a\n":
            raise ValueError(f"Not a PNG image: {path}")
        while chunk_header := stream.read(8):
            length, kind = struct.unpack(">I4s", chunk_header)
            payload = stream.read(length)
            stream.read(4)
            if kind == b"IHDR":
                width, height = struct.unpack(">II", payload[:8])
                alpha = payload[9] in (4, 6)
            if kind == b"tRNS":
                alpha = True
            if kind == b"IEND":
                break
    if not width or not height:
        raise ValueError(f"Missing PNG dimensions: {path}")
    return {"width": width, "height": height, "alpha": alpha}


def package_artwork(root: Path) -> None:
    sources = []
    exports = []
    for locale in LOCALES:
        source = root / locale / "panorama.png"
        sources.append(
            {
                "locale": locale,
                "file": source.relative_to(root).as_posix(),
                "sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
                **png_properties(source),
            }
        )
        for platform, (width, height) in FORMATS.items():
            folder = root / locale / platform
            cards = []
            for index, (filename, scene) in enumerate(SCENES):
                path = folder / filename
                properties = png_properties(path)
                expected = {"width": width, "height": height, "alpha": False}
                if properties != expected:
                    raise ValueError(f"Incorrect export dimensions or alpha: {path}")
                cards.append(
                    {
                        "file": path.relative_to(root).as_posix(),
                        "scene": scene,
                        "order": index + 1,
                        "source_x": index * width,
                        **properties,
                    }
                )
            archive = folder / "screenshots.zip"
            with zipfile.ZipFile(
                archive, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=6
            ) as bundle:
                for filename, _ in SCENES:
                    bundle.write(folder / filename, filename)
            exports.append(
                {
                    "locale": locale,
                    "platform": platform,
                    "archive": archive.relative_to(root).as_posix(),
                    "cards": cards,
                }
            )

    manifest = {
        "selection": "Emerald panorama with contained phones and clean headline backgrounds",
        "phone_layout": "Each phone is centered on its card axis using a rigid image strip; only side background strips are resized and the cut-edge pixels are preserved",
        "heading_background": "Uniform #064C3E background with native CoreText headings and no shadows",
        "heading_renderer": "tool/render_store_headings.swift",
        "heading_font": "Manrope Variable, weight 700, larger display size with common baselines",
        "heading_font_asset": "fonts/Manrope.ttf",
        "heading_font_license": "fonts/Manrope-OFL.txt",
        "heading_alignment": "Each line centered on the shared card and phone axis",
        "settings_currency": {"ru-RU": "RUB ₽", "en-US": "USD $"},
        "decoration": "No coral sphere; the ribbon and glass background remain continuous",
        "screen_content": "AI-retouched artwork based on app screenshots",
        "source_resolution_note": "Phone artwork is enlarged from the generated source; headings are typeset at the master export resolution",
        "composition_order": [scene for _, scene in SCENES],
        "export_command": "sh tool/export_store_artwork.sh",
        "image_processing": "sips resizing and exact CoreGraphics quarter crops",
        "app_store_composition": "Four full-height equal-width strips",
        "google_play_composition": "Proportional resize and equal-width strips with symmetric vertical cropping to 1:2",
        "prompts": "generation-prompts.json",
        "sources": sources,
        "exports": exports,
        "format_references": [
            "https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications/",
            "https://support.google.com/googleplay/android-developer/answer/9866151?hl=en",
        ],
    }
    (root / "manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    print("Prepared four ZIP archives, each containing the four upload PNGs")


if __name__ == "__main__":
    package_artwork(Path(sys.argv[1]) if len(sys.argv) > 1 else Path("store/graphics"))
