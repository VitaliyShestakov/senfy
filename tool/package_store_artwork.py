"""Validate Google Play PNGs and prepare the offline gallery and opt-in ZIPs."""
from __future__ import annotations

import argparse
import hashlib
import json
import struct
import zipfile
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / 'store' / 'google_play'
DOWNLOADS = ROOT.parent / 'downloads' / 'google_play'
FORMATS = [('phone', 'Смартфон', 1080, 1920),
           ('tablet-7', 'Планшет 7″', 1080, 1920),
           ('tablet-10', 'Планшет 10″', 2160, 3840)]
SCENES = [('01-overview', 'Обзор финансов', 'Financial overview'),
          ('02-new-expense', 'Новая операция', 'New transaction'),
          ('03-history', 'История операций', 'Transaction history'),
          ('04-settings', 'Настройки', 'Settings')]


def png_properties(path: Path) -> dict:
    with path.open('rb') as stream:
        if stream.read(8) != b'\x89PNG\r\n\x1a\n':
            raise ValueError(f'Expected PNG: {path}')
        properties = {}
        transparency = False
        while header := stream.read(8):
            if len(header) != 8:
                raise ValueError(f'Truncated PNG: {path}')
            length, kind = struct.unpack('>I4s', header)
            payload = stream.read(length)
            crc = stream.read(4)
            if len(payload) != length or len(crc) != 4:
                raise ValueError(f'Truncated PNG chunk: {path}')
            if zlib.crc32(kind + payload) & 0xffffffff != struct.unpack('>I', crc)[0]:
                raise ValueError(f'PNG chunk CRC mismatch: {path}')
            if kind == b'IHDR':
                width, height, depth, color = struct.unpack('>IIBB', payload[:10])
                properties = {'width': width, 'height': height, 'depth': depth, 'color': color}
            elif kind == b'tRNS':
                transparency = True
            elif kind == b'IEND':
                break
        if not properties:
            raise ValueError(f'Missing PNG dimensions: {path}')
        return {**properties, 'transparency': transparency}


def assets() -> list[dict]:
    result = [{'path': 'shared/app-icon.png', 'label': 'Значок приложения',
               'alt': 'Белый знак Senfy на изумрудном фоне', 'locale': 'shared',
               'group': 'branding', 'width': 512, 'height': 512, 'max_bytes': 1024 * 1024, 'alpha': True}]
    for locale in ('ru-RU', 'en-US'):
        result.append({'path': f'{locale}/feature-graphic.png', 'label': 'Картинка для описания',
                       'alt': 'Senfy: деньги под контролем' if locale == 'ru-RU' else 'Senfy: your money under control',
                       'locale': locale, 'group': 'branding', 'width': 1024, 'height': 500,
                       'max_bytes': 15 * 1024 * 1024, 'alpha': False})
        for device, label, width, height in FORMATS:
            for filename, russian, english in SCENES:
                result.append({'path': f'{locale}/{device}/{filename}.png',
                               'label': russian if locale == 'ru-RU' else english,
                               'alt': (russian if locale == 'ru-RU' else english) + ' · ' + label,
                               'locale': locale, 'group': device,
                               'width': width, 'height': height, 'max_bytes': 8 * 1024 * 1024, 'alpha': False})
    for asset in result:
        path = ROOT / 'graphics' / asset['path']
        properties = png_properties(path)
        if (properties['width'], properties['height']) != (asset['width'], asset['height']):
            raise ValueError(f'Wrong dimensions: {path}')
        if properties['depth'] != 8 or properties['color'] != (6 if asset['alpha'] else 2) or properties['transparency']:
            raise ValueError(f'Expected {"RGBA" if asset["alpha"] else "RGB"} 8-bit PNG: {path}')
        if asset['group'] != 'branding' and asset['width'] * 16 != asset['height'] * 9:
            raise ValueError(f'Expected exact 9:16 ratio: {path}')
        data = path.read_bytes()
        if not data or len(data) > asset['max_bytes']:
            raise ValueError(f'PNG exceeds the upload size limit: {path}')
        asset.update(bytes=len(data), sha256=hashlib.sha256(data).hexdigest(), crc32=zlib.crc32(data) & 0xffffffff)
    return result


def archive_specs(images: list[dict]) -> list[tuple[str, str, dict[str, dict]]]:
    result = []
    icon = next(a for a in images if a['locale'] == 'shared')
    for locale in ('ru-RU', 'en-US'):
        localized = [a for a in images if a['locale'] == locale]
        members = {'app-icon.png': icon, **{a['path'].removeprefix(locale + '/'): a for a in localized}}
        result.append((locale, f'senfy-google-play-{locale}.zip', members))
        for device, _, _, _ in FORMATS:
            members = {Path(a['path']).name: a for a in localized if a['group'] == device}
            if len(members) != 4:
                raise ValueError(f'Incomplete set: {locale}/{device}')
            result.append((locale + '-' + device, f'senfy-google-play-{locale}-{device}.zip', members))
    result.append(('all', 'senfy-google-play-all.zip', {a['path']: a for a in images}))
    return result


def matching_archive(path: Path, members: dict[str, dict]) -> bool:
    if not path.is_file():
        return False
    try:
        with zipfile.ZipFile(path) as archive:
            if sorted(archive.namelist()) != sorted(members):
                return False
            return all(archive.getinfo(name).file_size == asset['bytes'] and
                       archive.getinfo(name).CRC == asset['crc32'] for name, asset in members.items())
    except (OSError, zipfile.BadZipFile):
        return False


def prepare_archives(images: list[dict], requested: bool) -> list[dict]:
    result = []
    for identifier, filename, members in archive_specs(images):
        path = DOWNLOADS / filename
        if requested:
            path.parent.mkdir(parents=True, exist_ok=True)
            with zipfile.ZipFile(path, 'w', compression=zipfile.ZIP_STORED) as archive:
                for name, asset in members.items():
                    info = zipfile.ZipInfo(name, date_time=(2020, 1, 1, 0, 0, 0))
                    info.compress_type = zipfile.ZIP_STORED
                    info.external_attr = 0o644 << 16
                    archive.writestr(info, (ROOT / 'graphics' / asset['path']).read_bytes())
        if matching_archive(path, members):
            result.append({'id': identifier, 'path': '../downloads/google_play/' + filename,
                           'png_count': len(members), 'bytes': path.stat().st_size})
    return result


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archives', action='store_true', help='Create the requested local upload ZIPs')
    args = parser.parse_args()
    images = assets()
    archives = prepare_archives(images, args.archives)
    sources = sorted(p.relative_to(ROOT / 'graphics').as_posix()
                     for p in (ROOT / 'graphics' / 'sources').rglob('*') if p.is_file() and p.name != '.DS_Store')
    manifest = {'schema_version': 1, 'platform': 'Google Play', 'locales': ['ru-RU', 'en-US'],
                'assets': images, 'archives': archives, 'source_files': sources,
                'source_series': '../app_store/index.html',
                'render_command': 'sh tool/export_store_artwork.sh --archives',
                'requirements_source': 'https://support.google.com/googleplay/android-developer/answer/9866151',
                'adaptation_note': 'Recomposed App Store marketing scenes with generic Android vector device frames; not runtime captures'}
    (ROOT / 'artwork.json').write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + '\n')
    template = Path(__file__).with_name('google_play_artwork.html').read_text()
    (ROOT / 'artwork.html').write_text(template.replace('__ARTWORK_JSON__', json.dumps(manifest, ensure_ascii=False).replace('<', '\\u003c')))
    total = sum(a['bytes'] for a in images) / 1048576
    print(f'Validated {len(images)} PNGs ({total:.1f} MiB): exact dimensions, colors, CRCs and size limits')
    print(f'Prepared offline RU/EN gallery with {len(archives)} current ZIPs')


if __name__ == '__main__':
    main()
