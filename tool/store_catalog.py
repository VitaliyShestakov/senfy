"""Refresh offline store catalogs and local TXT downloads without rendering or ZIP creation."""
from __future__ import annotations

import json
from pathlib import Path

from app_store_catalog import prepare as prepare_app_store
from package_store_artwork import prepare_archives

STORE = Path(__file__).resolve().parents[1] / 'store'
TOOL = Path(__file__).resolve().parent
LOCALES = ('ru-RU', 'en-US')
TEXT_LABELS = {
    'name': 'Название', 'subtitle': 'Подзаголовок',
    'short_description': 'Краткое описание',
    'promotional_text': 'Рекламный текст', 'keywords': 'Ключевые слова',
    'description': 'Описание', 'name_alternatives': 'Другие названия',
    'subscription_name': 'Название подписки',
    'subscription_description': 'Описание подписки',
    'subscription_product_id': 'Product ID',
    'retention_header': 'Заголовок удержания',
    'retention_body': 'Текст удержания', 'review_notes': 'Для проверки',
}


def embedded(value: object) -> str:
    return json.dumps(value, ensure_ascii=False).replace('<', '\\u003c')


def write_json(path: Path, value: object) -> None:
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n')


def prepare_google_play() -> tuple[dict, dict]:
    root = STORE / 'google_play'
    catalog = json.loads((root / 'catalog.json').read_text())
    if [entry['folder'] for entry in catalog['localizations']] != list(LOCALES):
        raise ValueError('Google Play catalog must contain ru-RU and en-US')
    for entry in catalog['localizations']:
        for key, text in entry['fields'].items():
            if len(text) > catalog['character_limits'][key]:
                raise ValueError(f'Overlong Google Play text: {entry["folder"]}/{key}')
    template = (TOOL / 'google_play_catalog.html').read_text()
    (root / 'index.html').write_text(template.replace('__CATALOG_JSON__', embedded(catalog)))
    artwork = json.loads((root / 'artwork.json').read_text())
    # Existing archives are validated from their directory/CRC metadata only;
    # this command never creates or rewrites ZIPs or rendered PNGs.
    artwork['archives'] = prepare_archives(artwork['assets'], requested=False)
    write_json(root / 'artwork.json', artwork)
    template = (TOOL / 'google_play_artwork.html').read_text()
    (root / 'artwork.html').write_text(template.replace('__ARTWORK_JSON__', embedded(artwork)))
    return catalog, artwork


def download_texts(identifier: str, catalog: dict) -> dict:
    downloads = STORE / 'downloads' / identifier
    result = {}
    for entry in catalog['localizations']:
        locale = entry['folder']
        texts = dict(entry['fields'])
        if identifier == 'app_store':
            texts['name_alternatives'] = '\n'.join(entry['name_alternatives'])
            texts['review_notes'] = entry['review_notes']
            for group in ('subscription', 'retention'):
                texts.update({group + '_' + key: value
                              for key, value in entry[group].items()})
        result[locale] = []
        for key, text in texts.items():
            path = downloads / locale / (key + '.txt')
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text + '\n')
            result[locale].append({'label': TEXT_LABELS[key],
                                   'path': path.relative_to(STORE).as_posix()})
    return result


def store_summary(identifier: str, catalog: dict, artwork: dict) -> dict:
    app_store = identifier == 'app_store'
    root = STORE / identifier
    label = 'App Store' if app_store else 'Google Play'
    texts = download_texts(identifier, catalog)
    archives = []
    google_archives = {Path(a['path']).name: a for a in artwork.get('archives', [])}
    for path in sorted((STORE / 'downloads' / identifier).glob('*.zip')):
        if not app_store and path.name not in google_archives:
            continue
        archive_locale = next((locale for locale in LOCALES if locale in path.name), 'shared')
        if app_store:
            archive_label = path.stem
        else:
            key = google_archives[path.name]['id']
            device = next((name for suffix, name in
                           [('tablet-10', 'Планшет 10″'), ('tablet-7', 'Планшет 7″'), ('phone', 'Смартфон')]
                           if key.endswith('-' + suffix)), None)
            archive_label = device or ('Всё RU + EN' if key == 'all' else 'Полный комплект графики')
        archives.append({'label': archive_label, 'locale': archive_locale,
                         'path': path.relative_to(STORE).as_posix(),
                         'bytes': path.stat().st_size})
    locales = {}
    for entry in catalog['localizations']:
        locale = entry['folder']
        locales[locale] = {
            'name': entry['fields']['name'],
            'summary': entry['fields']['subtitle' if app_store else 'short_description'],
            'preview': f'{identifier}/graphics/{locale}/' +
                       ('product-page-header.png' if app_store else 'feature-graphic.png'),
            'texts': texts[locale],
        }
    return {
        'id': identifier, 'label': label, 'locales': locales,
        'text_url': f'{identifier}/index.html',
        'graphics_url': f'{identifier}/' + ('index.html' if app_store else 'artwork.html'),
        'downloads': f'downloads/{identifier}/', 'archives': archives,
        'formats': 'iPhone · iPad 13″ · Duo · Подписка и удержание' if app_store else
                   'Иконка · Баннер · Смартфон · Планшеты 7″ и 10″',
        'png_count': len(artwork['assets']),
        'available': sum((root / 'graphics' / a['path']).is_file() for a in artwork['assets']),
    }


def main() -> None:
    apple = prepare_app_store(STORE / 'app_store')
    google = prepare_google_play()
    data = [store_summary(identifier, *materials)
            for identifier, materials in [('app_store', apple), ('google_play', google)]]
    template = (TOOL / 'store_catalog.html').read_text()
    (STORE / 'index.html').write_text(template.replace('__STORES_JSON__', embedded(data)))
    print('Prepared store/index.html, RU/EN catalogs and TXT files in store/downloads')
    print('Existing ZIPs retained; no archives or images created')


if __name__ == '__main__':
    main()
