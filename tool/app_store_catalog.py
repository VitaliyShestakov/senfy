"""Generate the offline App Store catalog; bundles are opt-in local exports."""
from __future__ import annotations

import argparse
import json
import struct
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / 'store' / 'app_store'
DEVICES = [
    {'id': 'iphone', 'label': 'iPhone', 'width': 1206, 'height': 2622},
    {'id': 'ipad-13', 'label': 'iPad 13″', 'width': 2064, 'height': 2752},
    {'id': 'iphone-duo-outer', 'label': 'iPhone Duo · внешний', 'width': 1398, 'height': 2034},
    {'id': 'iphone-duo-inner', 'label': 'iPhone Duo · внутренний', 'width': 2007, 'height': 2853},
]
SCENES = [('01-overview', 'Обзор финансов'), ('02-new-expense', 'Новая операция'),
          ('03-history', 'История операций'), ('04-settings', 'Настройки')]


def png_properties(path: Path) -> dict[str, int | bool]:
    with path.open('rb') as stream:
        if stream.read(8) != b'\x89PNG\r\n\x1a\n':
            raise ValueError(f'Not a PNG: {path}')
        properties = {}
        while header := stream.read(8):
            length, kind = struct.unpack('>I4s', header)
            payload = stream.read(length)
            stream.read(4)
            if kind == b'IHDR':
                width, height = struct.unpack('>II', payload[:8])
                properties = {'width': width, 'height': height, 'alpha': payload[9] in (4, 6)}
            elif kind == b'tRNS':
                properties['alpha'] = True
            elif kind == b'IEND':
                break
    if not properties:
        raise ValueError(f'Missing PNG header: {path}')
    return properties


def asset_manifest(root: Path) -> dict:
    assets = []
    for locale in ('ru-RU', 'en-US'):
        for device in DEVICES:
            for name, label in SCENES:
                assets.append({'path': f'{locale}/screenshots/{device["id"]}/{name}.png',
                               'label': label, 'locale': locale, 'section': 'screenshots',
                               'device': device['id'], 'width': device['width'], 'height': device['height']})
        for filename, label, width, height in (
            ('product-page-header', 'Заголовок страницы продукта', 3840, 1646),
            ('search-results', 'Результат поиска', 1920, 1280),
        ):
            assets.append({'path': f'{locale}/{filename}.png', 'label': label,
                           'locale': locale, 'section': 'app', 'width': width, 'height': height})
    for path, label, section, width, height in (
        ('shared/retention-message.png', 'Сообщение для удержания · RU / EN', 'subscription', 3840, 2160),
        ('shared/subscription-promo.png', 'Промо подписки · RU / EN', 'subscription', 1024, 1024),
        ('review/paywall-review.png', 'Снимок для проверки · $4.99 в неделю', 'review', 1206, 2622),
    ):
        assets.append({'path': path, 'label': label, 'locale': 'shared', 'section': section,
                       'width': width, 'height': height})
    graphics = root / 'graphics'
    for asset in assets:
        path = graphics / asset['path']
        if path.exists():
            expected = {'width': asset['width'], 'height': asset['height'], 'alpha': False}
            if png_properties(path) != expected:
                raise ValueError(f'Incorrect dimensions or transparency: {path}')
    previous = root / 'artwork.json'
    previous_files = json.loads(previous.read_text()).get('files', []) if previous.exists() else []
    source_files = [p.relative_to(graphics).as_posix() for p in (graphics / 'sources').rglob('*')
                    if p.is_file() and p.name != '.DS_Store'] if (graphics / 'sources').exists() else []
    files = sorted(set([a['path'] for a in assets] + source_files + previous_files))
    return {'schema_version': 1, 'graphics_folder': 'graphics', 'devices': DEVICES,
            'assets': assets, 'files': files,
            'adaptation_note': 'iPad и iPhone Duo — адаптации текущей рекламной серии; интерфейс на этих устройствах не проверен'}


def prepare(root: Path) -> tuple[dict, dict]:
    catalog = json.loads((root / 'catalog.json').read_text())
    if [e['folder'] for e in catalog['localizations']] != ['ru-RU', 'en-US']:
        raise ValueError('Catalog must contain only ru-RU and en-US, in that order')
    limits = catalog['character_limits']
    for entry in catalog['localizations']:
        for key, text in entry['fields'].items():
            if len(text) > limits[key]:
                raise ValueError(f'Overlong {entry["folder"]}/{key}')
        for text in entry['name_alternatives']:
            if len(text) > limits['name']:
                raise ValueError('Overlong alternative name')
        for key, text in entry['subscription'].items():
            limit = limits.get('subscription_' + key)
            if limit and len(text) > limit:
                raise ValueError(f'Overlong subscription {key}')
        for key, text in entry['retention'].items():
            if len(text) > limits['retention_' + key]:
                raise ValueError(f'Overlong retention {key}')
        if len(entry['review_notes']) > limits['review_notes']:
            raise ValueError('Overlong review notes')
    artwork = asset_manifest(root)
    (root / 'artwork.json').write_text(json.dumps(artwork, ensure_ascii=False, indent=2) + '\n')
    template = (Path(__file__).parent / 'app_store_catalog.html').read_text()
    for marker, value in (('__CATALOG_JSON__', catalog), ('__ARTWORK_JSON__', artwork)):
        template = template.replace(marker, json.dumps(value, ensure_ascii=False).replace('<', '\\u003c'))
    (root / 'index.html').write_text(template)
    return catalog, artwork


def bundle(root: Path, catalog: dict, artwork: dict, destination: Path) -> None:
    missing = [name for name in artwork['files'] if not (root / 'graphics' / name).is_file()]
    if missing:
        raise ValueError('Incomplete graphics folder: ' + ', '.join(missing))
    downloads = (root.parent / 'downloads' / 'app_store').resolve()
    if downloads not in destination.resolve().parents or destination.suffix != '.zip':
        raise ValueError('Bundle destination must be under store/downloads/app_store')
    destination.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(destination, 'w', zipfile.ZIP_STORED) as archive:
        archive.write(root / 'catalog.json', 'catalog.json')
        archive.write(root / 'artwork.json', 'artwork.json')
        for name in artwork['files']:
            archive.write(root / 'graphics' / name, 'graphics/' + name)
        for entry in catalog['localizations']:
            for key, value in entry['fields'].items():
                archive.writestr(f'texts/{entry["folder"]}/{key}.txt', value + '\n')
            extra = {'name_alternatives': '\n'.join(entry['name_alternatives']),
                     'review_notes': entry['review_notes']}
            for group in ('subscription', 'retention'):
                extra.update({group + '_' + key: value
                              for key, value in entry[group].items()})
            for key, value in extra.items():
                archive.writestr(f'texts/{entry["folder"]}/{key}.txt', value + '\n')
    print(f'Local backup: {destination}')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--bundle', action='store_true', help='Also create an ignored local backup ZIP')
    args = parser.parse_args()
    catalog, artwork = prepare(ROOT)
    if args.bundle:
        bundle(ROOT, catalog, artwork, ROOT.parent / 'downloads' / 'app_store' / 'app-store-backup.zip')
    print(f'Prepared offline RU/EN catalog with {len(artwork["assets"])} image slots')
