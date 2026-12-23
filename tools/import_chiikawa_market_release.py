"""Import verified official Chiikawa Market release listings into the public catalog."""
from __future__ import annotations

import argparse
import datetime as dt
import json
import re
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.parse import parse_qsl, urlencode, urlsplit, urlunsplit

from catalog_normalize import normalize_category
from catalog_public_meta import build_public_catalog_meta, duplicate_summary
from import_agent_goods_intake import CATALOG_FIELDS
from localize_public_catalog import GLOSSARY, translate_all
from split_catalog_variants import CHARACTERS as DESIGN_CHARACTERS, design_base_name, design_names, download_primary

ROOT = Path(__file__).resolve().parents[1]
PRIVATE = ROOT / '_local'
CATALOG = ROOT / 'data/catalog_public.json'
META = ROOT / 'data/catalog_public_meta.json'
COUNT = re.compile(r'全\s*(\d+)\s*種')
PACK = re.compile(r'(?i)\b1\s*BOX\b|1\s*袋\s*\d+\s*個入')
LOCALES = {'ko': 'name_ko', 'en': 'name_en', 'zh': 'name_zh', 'ja': 'name_ja'}
SALES_NOTE = re.compile(r'予約|発送|配送|納品|キャンペーン|受注|発売|예[약정]|한정 수량|배송|순차|캠페인|발매|预[售约]|发[货售]|限量|促销|pre[- ]?order|limited quantity|shipping|delivery|campaign|release date', re.I)

# Individually verified official sale prices for the boxed purchase option.
BOX_PRICES = {'4571609416135': 2640, '4571609416159': 3300, '4571609413318': 4620}
BOX_LABELS = {'name_ko': '풀박스', 'name_en': 'Full box', 'name_ja': 'BOX',
              'name_zh': '整盒', 'name_zh_hant': '整盒'}
SINGLE_LABELS = {'name_ko': '낱개 구매 (랜덤)', 'name_en': 'Single (random)',
                 'name_ja': '単品（ランダム）', 'name_zh': '单件（随机）', 'name_zh_hant': '單件（隨機）'}
CHARACTERS = {
    'ちいかわ': '치이카와', 'ハチワレ': '하치와레', 'うさぎ': '우사기',
    'モモンガ': '모몽가', 'くりまんじゅう': '쿠리만쥬', 'ラッコ': '랏코',
    'シーサー': '시사', '古本屋': '헌책방', 'あのこ': '아노코',
    'でかつよ': '데카츠요', 'セイレーン': '세이렌', 'カブトムシ': '카부토무시',
}
SERIES = {'ちいかわクリニック': '치이카와 클리닉', 'ちいかわ×ANA': '치이카와 × ANA',
          '映画ちいかわ': '극장판 치이카와', 'ちいかわパーク': '치이카와 파크',
          'ちいかわ寿司': '치이카와 스시', 'ちいかわベーカリー': '치이카와 베이커리'}

# Preserve frequently used product names and franchise vocabulary during translation.
RELEASE_GLOSSARY = [
    ('치이카와 클리닉', 'ちいかわクリニック', 'Chiikawa Clinic', '吉伊卡哇诊所'),
    ('극장판 치이카와 인어섬의 비밀', '映画ちいかわ 人魚の島のひみつ', 'Chiikawa Movie: The Secret of Mermaid Island', '吉伊卡哇电影：人鱼岛的秘密'),
    ('극장판 치이카와', '映画ちいかわ', 'Chiikawa Movie', '吉伊卡哇电影'),
    ('치이카와 파크', 'ちいかわパーク', 'Chiikawa Park', '吉伊卡哇乐园'),
    ('치이카와 베이커리', 'ちいかわベーカリー', 'Chiikawa Bakery', '吉伊卡哇面包店'),
    ('헌책방', '古本屋', 'Kani', '古本屋'),
    ('세이렌', 'セイレーン', 'Siren', '塞壬'),
    ('복의 신 쿠리만쥬와 오카메', '福の神なくりまんじゅう・おかめ', 'Lucky God Kurimanju and Okame', '福神栗子馒头和阿龟'),
    ('상냥해진 우사기와 부적 세트', '優しくなったうさぎとお守りセット', 'Gentle Usagi and Good Luck Charm Set', '变温柔的乌萨奇与护身符套装'),
    ('간호사가 된 친구들', 'ナースなみんな', 'Everyone as Nurses', '护士造型的大家'),
    ('치아가 된 친구들', '歯なみんな', 'Everyone as Teeth', '牙齿造型的大家'),
    ('엑스레이', 'レントゲン', 'X-ray', 'X光'),
    ('약 봉투', 'おくすり袋', 'Medicine Bag', '药袋'),
    ('러버 스트랩 키링', 'ラバーストラップキーホルダー', 'Rubber Strap Keychain', '橡胶挂绳钥匙扣'),
    ('치이프라', 'ちいプラ', 'Chiipla', '吉伊拼装模型'),
    ('자전거', '自転車', 'Bicycle', '自行车'),
    ('트레이딩', 'トレーディング', 'Trading', '随机收藏'),
    ('릴 키케이스', 'リール付きキーケース', 'Retractable Key Case', '伸缩钥匙包'),
    ('접이식 에코백', 'ポケッタブルエコバッグ', 'Foldable Eco Bag', '折叠环保袋'),
    ('아크릴 바인더 메모', 'アクリルバインダー付きメモ', 'Memo Pad with Acrylic Binder', '亚克力活页夹便签'),
    ('봉봉드롭 스티커', 'ボンボンドロップシール', 'Bonbon Drop Sticker', '糖果滴胶贴纸'),
    ('실링 핀', 'シーリングピンズ', 'Wax Seal Pins', '火漆印章徽章'),
    ('연결 미니 케이스', 'つながる！ミニケース', 'Connectable Mini Case', '可连接迷你盒'),
    ('포스터풍 반짝이 카드', 'ポスター風きらきらカード', 'Poster Style Glitter Card', '海报风闪卡'),
    ('젓가락 받침', '箸置き', 'Chopstick Rest', '筷子托'),
    ('스테인리스 텀블러', 'ステンレスタンブラー', 'Stainless Steel Tumbler', '不锈钢随行杯'),
    ('랜티큘러 키링', 'レンチキュラーキーホルダー', 'Lenticular Keychain', '光栅钥匙扣'),
    ('마스코트 세트', 'マスコットセット', 'Mascot Set', '毛绒挂件套装'),
]


def product_handle(url):
    path = urlsplit(url or '').path
    if '/products/' not in path:
        return ''
    return path.rsplit('/products/', 1)[1].strip('/')


def base_handle(handle):
    return re.sub(r'^(\d{13})-[\w-]+$', r'\1', handle)


def ean13(value):
    if not re.fullmatch(r'\d{13}', value):
        return None
    checksum = sum(int(n) * (1 if i % 2 == 0 else 3) for i, n in enumerate(value))
    return value if checksum % 10 == 0 else None


def infer_character(title):
    body = re.sub(r'^ちいかわ\s*', '', title)
    body = re.sub(r'ちいかわクリニック|映画ちいかわ|ちいかわパーク|ちいかわ寿司|ちいかわベーカリー|ちいかわ×ANA', '', body)
    matching = [ko for ja, ko in CHARACTERS.items() if ja in body]
    if len(matching) == 1:
        return matching[0]
    return '단체' if matching else '미확인'


def primary_url(url):
    if not url:
        return None
    parsed = urlsplit(url)
    query = urlencode([(k, v) for k, v in parse_qsl(parsed.query) if k != 'width'])
    return urlunsplit((parsed.scheme, parsed.netloc, parsed.path, query, ''))


def clean_title(title):
    def remove_sales_note(match):
        return '' if SALES_NOTE.search(match[0]) else match[0]

    title = re.sub(r'〖[^〗]+〗|【[^】]+】|\[[^\]]+\]', remove_sales_note, title)
    return ' '.join(title.split())


def read_official_listings(cache):
    by_code = {}
    keys = sorted((key for key in cache if key.endswith(':ja')),
                  key=lambda key: (key.startswith('pre'), key))
    for key in keys:
        collection = key.split(':')[0]
        for handle, entry in cache[key].items():
            code = base_handle(handle)
            if code in by_code:
                continue
            names = {field: clean_title(cache.get(f'{collection}:{language}', {}).get(handle, {}).get('name', ''))
                     for language, field in LOCALES.items()}
            title = entry['name']
            date = entry['date']
            # An explicit street date takes precedence over the preorder date.
            release = re.search(r'(20\d{2})年\s*(\d{1,2})月\s*(\d{1,2})日\s*発売', title)
            if release:
                date = f'{int(release[1]):04d}{int(release[2]):02d}{int(release[3]):02d}'
            by_code[code] = dict(entry, name=names['name_ja'], date=date,
                                 explicit_release=release is not None, names=names)
    return by_code


def official_market_code(row):
    url = row.get('source_url') or ''
    return base_handle(product_handle(url)) if urlsplit(url).hostname == 'chiikawamarket.jp' else ''


def enrich_existing(rows, official, verified_photos):
    from opencc import OpenCC

    traditional = OpenCC('s2t')
    tasks, stats = [], Counter()
    image_groups = Counter(urlsplit(primary_url(x['image'])).path for x in official.values() if x.get('image'))
    for row in rows:
        code = official_market_code(row)
        listing = official.get(code)
        number = row.get('variant_index')
        names_changed = False
        if listing:
            if listing['explicit_release']:
                date = dt.datetime.strptime(listing['date'], '%Y%m%d').date().isoformat()
                if row.get('release_date') != date:
                    row['release_date'] = date
                    stats['release_dates_corrected'] += 1
            names = listing['names'].copy()
            if names.get('name_zh'):
                names['name_zh_hant'] = traditional.convert(names['name_zh'])
            marked = row.get('machine_translated_names') or []
            aliases = list(row.get('name_aliases') or [])
            for field, official_name in names.items():
                if not official_name:
                    continue
                old = row.get(field) or ''
                _, separator, suffix = old.rpartition(' / ')
                if number and separator:
                    official_name = f'{design_base_name(official_name)} / {suffix}'
                elif (row.get('catalog_role') == 'box' and separator
                      and (suffix in {'박스', '풀박스', 'Full box', 'BOX', '整盒'} or re.search(r'\d', suffix))):
                    official_name += f' / {suffix}'
                elif row.get('catalog_role') == 'single':
                    official_name = f'{design_base_name(official_name)} / {SINGLE_LABELS[field]}'
                if old != official_name:
                    row[field] = official_name
                    if old and field in {'name_ko', 'name_ja'} and old not in aliases:
                        aliases.append(old)
                    names_changed = True
                if field in marked:
                    marked = [locale for locale in marked if locale != field]
                    names_changed = True
            if names_changed:
                row['name_aliases'] = aliases
                if marked:
                    row['machine_translated_names'] = marked
                else:
                    row.pop('machine_translated_names', None)
                stats['official_name_rows'] += 1
            if not number and listing.get('image') and not row.get('image_url'):
                url = primary_url(listing['image'])
                role = 'reference' if row.get('variant_group_key') or image_groups[urlsplit(url).path] > 1 else 'product'
                tasks.append((row, url, role))
        photos = verified_photos.get(code, {})
        if number == 0 and row.get('catalog_role') in {'collection_parent', 'box'} and photos.get('0', {}).get('url'):
            group_photo = primary_url(photos['0']['url'])
            if primary_url(row.get('image_url')) != group_photo or row.get('image_role') != 'reference':
                tasks = [(item, url, role) for item, url, role in tasks if item is not row]
                tasks.append((row, group_photo, 'reference'))
        photo = photos.get(str(number), {}) if number else {}
        if photo.get('url'):
            url = primary_url(photo['url'])
            if row.get('image_role') != 'product' or primary_url(row.get('image_url')) != url:
                tasks.append((row, url, 'product'))
            if photo.get('character') and row.get('character_name') in (None, '미확인', '기타'):
                character = photo['character']
                row['character_name'] = character
                if character in DESIGN_CHARACTERS:
                    en, ja, zh = DESIGN_CHARACTERS[character]
                    for field, label in {'name_ko': character, 'name_en': en, 'name_ja': ja,
                                         'name_zh': zh, 'name_zh_hant': traditional.convert(zh)}.items():
                        if row.get(field) and not row[field].endswith(f'({label})'):
                            row[field] += f' ({label})'
                stats['variant_characters_confirmed'] += 1
    return tasks, stats


def apply_sale_options(rows, reviewed_options, cache_path):
    """Keep the actual blind single, the full box and each collectible design separate."""
    groups = {}
    barcode_owners = {}
    for row in rows:
        group = row.get('variant_group_key')
        if group and official_market_code(row):
            groups.setdefault(group, []).append(row)
        if row.get('barcode'):
            barcode_owners.setdefault(row['barcode'], []).append(row)
    next_index = max(row['catalog_index'] for row in rows) + 1
    additions, stats = [], Counter()
    for group, lineup in groups.items():
        parent = next((row for row in lineup if row.get('variant_index') == 0), None)
        if parent is None:
            continue
        code = base_handle(product_handle(group))
        cached = cache_path / f'{parent["catalog_index"]}.json'
        options = reviewed_options.get(code)
        if not options and cached.is_file():
            options = json.loads(cached.read_text(encoding='utf-8')).get('variants', [])
        single = next((option for option in options or [] if option.get('title') == '単品'), None)
        box = next((option for option in options or [] if re.match(r'(?i)^BOX\b', option.get('title', ''))), None)
        if not single or not box or len(options) != 2:
            continue
        if any(not isinstance(option.get('price'), int) or option['price'] <= 0 for option in (single, box)):
            continue
        single_barcode = ean13(str(single.get('barcode') or single.get('sku') or ''))
        box_barcode = ean13(str(box.get('barcode') or box.get('sku') or ''))
        single_row = next((row for row in lineup if row.get('catalog_role') == 'single'), None)
        selected_indexes = {parent['catalog_index']}
        if single_row is not None:
            selected_indexes.add(single_row['catalog_index'])
        if not single_barcode or not box_barcode or single_barcode == box_barcode or any(
                other['catalog_index'] not in selected_indexes
                for barcode in (single_barcode, box_barcode)
                for other in barcode_owners.get(barcode, [])):
            continue
        product_url = f'https://chiikawamarket.jp/products/{code}'
        # Copy the raw title before assigning the full box's own code and price.
        base_names = {field: clean_title(parent[field].removesuffix(f' / {label}').removesuffix(' / 박스'))
                      for field, label in BOX_LABELS.items()}
        box_names = {field: f'{base_names[field]} / {label}' for field, label in BOX_LABELS.items()}
        box_update = dict(box_names, catalog_role='box', official_price_jpy=box['price'] // 100,
                          official_price_krw=None, barcode=box_barcode, collection_barcode=None,
                          source_url=f'{product_url}?variant={box["id"]}' if box.get('id') else product_url)
        if any(parent.get(field) != value for field, value in box_update.items()):
            parent.update(box_update)
            stats['full_box_rows_updated'] += 1
        single_names = {field: f'{design_base_name(base_names[field])} / {label}' for field, label in SINGLE_LABELS.items()}
        single_update = dict(single_names, catalog_role='single', variant_index=None,
                             official_price_jpy=single['price'] // 100, official_price_krw=None,
                             barcode=single_barcode, collection_barcode=None,
                             source_url=f'{product_url}?variant={single["id"]}' if single.get('id') else product_url,
                             image_url=None, local_image_path=None, image_role='unverified', name_aliases=[])
        if single_row is None:
            single_row = dict(parent, **single_update, catalog_index=next_index)
            additions.append(single_row)
            next_index += 1
            stats['random_single_rows_added'] += 1
        elif any(single_row.get(field) != value for field, value in single_update.items()):
            single_row.update(single_update)
            stats['random_single_rows_updated'] += 1
        barcode_owners[box_barcode] = [parent]
        barcode_owners[single_barcode] = [single_row]
        for row in lineup:
            if row.get('catalog_role') != 'variant':
                continue
            unit_price = single['price'] // 100
            if row.get('official_price_jpy') != unit_price or row.get('collection_barcode') != single_barcode:
                row.update(official_price_jpy=unit_price, official_price_krw=None, collection_barcode=single_barcode)
                stats['design_sale_rows_updated'] += 1
    return additions, stats


def import_candidates(existing, listings):
    handles = {base_handle(product_handle(r.get('source_url'))) for r in existing
               if 'chiikawamarket.jp' in (r.get('source_url') or '')}
    barcodes = {r.get(field) for r in existing for field in ('barcode', 'collection_barcode') if r.get(field)}
    image_counts = Counter(urlsplit(primary_url(x['image'])).path for x in listings if x.get('image'))
    results = []
    for listing in sorted(listings, key=lambda x: (x['date'], x['url'])):
        handle = product_handle(listing['url'])
        base = base_handle(handle)
        barcode = ean13(base)
        if not handle or base in handles or barcode in barcodes:
            continue
        title = listing['name'].strip()
        if not title or not re.search('[ぁ-んァ-ン一-龯]', title):
            continue
        date = dt.datetime.strptime(listing['date'], '%Y%m%d').date().isoformat()
        image = primary_url(listing.get('image'))
        series = next((ko for ja, ko in SERIES.items() if ja in title), '치이카와 마켓')
        category = normalize_category(None, fallback_text=title)
        if category == '굿즈' and 'マスコット' in title:
            category = '마스코트'
        row = dict(name_ko=title, name_ja=title, category=category, character_name=infer_character(title),
                   affiliation='치이카와', series_name=series, sub_series='공식 마켓',
                   official_price_jpy=listing['price'], barcode=barcode,
                   source_url=f'https://chiikawamarket.jp/products/{handle}', source_store='치이카와 마켓',
                   release_date=date, image_url=None, local_image_path=None, image_role='unverified')
        row.update({key: value for key, value in listing.get('names', {}).items() if value})
        # A collection listing photo is evidence of the exact product unless reused across products.
        role = 'reference' if image and image_counts[urlsplit(image).path] > 1 else 'product'
        results.append((row, listing, image, role))
        handles.add(base)
        if barcode:
            barcodes.add(barcode)
    return results


def expand_variants(candidates, next_index, verified_photos):
    from opencc import OpenCC

    traditional = OpenCC('s2t')
    rows, tasks = [], []
    for parent, listing, image, role in candidates:
        parent['catalog_index'] = next_index
        next_index += 1
        rows.append(parent)
        count_match = COUNT.search(parent['name_ja'])
        count = int(count_match[1]) if count_match else 0
        if not 2 <= count <= 60:
            if listing.get('from'):
                parent['official_price_jpy'] = None
            if image:
                tasks.append((parent, image, role))
            continue
        code = base_handle(product_handle(parent['source_url']))
        source_price = parent['official_price_jpy']
        packed = bool(PACK.search(parent['name_ja']))
        box_price = source_price if packed else BOX_PRICES.get(code)
        base = dict(parent)
        parent.update(catalog_role='box' if box_price is not None else 'collection_parent',
                      variant_group_key=parent['source_url'], variant_index=0, variant_count=count)
        if box_price is not None:
            parent['official_price_jpy'] = box_price
        if not packed and box_price is not None:
            for key, suffix in [('name_ko', '박스'), ('name_en', 'Full box'), ('name_ja', 'BOX'), ('name_zh', '整盒'), ('name_zh_hant', '整盒')]:
                parent[key] += f' / {suffix}'
        if image:
            tasks.append((parent, image, 'reference'))
        for number in range(1, count + 1):
            photos = verified_photos.get(code, {})
            photo = photos.get(str(number), {})
            character = photo.get('character')
            variant = dict(base)
            variant.update(design_names(base, number, count, character), catalog_index=next_index,
                           catalog_role='variant', variant_group_key=parent['source_url'], variant_index=number,
                           variant_count=count, barcode=None, collection_barcode=base.get('barcode'),
                           character_name=character or '미확인', official_price_jpy=None if packed else source_price,
                           image_url=None, local_image_path=None, image_role='unverified', name_aliases=[])
            variant['name_zh_hant'] = traditional.convert(variant['name_zh'])
            rows.append(variant)
            next_index += 1
            if photo.get('url'):
                tasks.append((variant, primary_url(photo['url']), 'product'))
    return rows, tasks


def main():
    parser = argparse.ArgumentParser()
    source = parser.add_mutually_exclusive_group(required=True)
    source.add_argument('--input', type=Path)
    source.add_argument('--collections', type=Path)
    parser.add_argument('--gallery-map', type=Path)
    parser.add_argument('--sale-options', type=Path)
    parser.add_argument('--model', required=True)
    parser.add_argument('--write', action='store_true')
    args = parser.parse_args()
    payload = json.loads(CATALOG.read_text(encoding='utf-8'))
    existing = payload['items']
    official = read_official_listings(json.loads(args.collections.read_text(encoding='utf-8'))) if args.collections else {}
    listings = list(official.values()) if args.collections else json.loads(args.input.read_text(encoding='utf-8'))
    verified_photos = json.loads(args.gallery_map.read_text(encoding='utf-8')) if args.gallery_map else {}
    reviewed_options = json.loads(args.sale_options.read_text(encoding='utf-8')) if args.sale_options else {}
    candidates = import_candidates(existing, listings)
    prior_tasks, updates = enrich_existing(existing, official, verified_photos)
    print('New distinct official listings:', len(candidates), 'with official images:', sum(x[2] is not None for x in candidates), flush=True)
    print('Existing names refreshed:', updates['official_name_rows'], 'existing photos to add:', len(prior_tasks), flush=True)
    if not args.write or not (candidates or updates or prior_tasks or args.sale_options):
        return
    GLOSSARY.extend(RELEASE_GLOSSARY)
    parents = [candidate[0] for candidate in candidates]
    if parents:
        translate_all(parents, PRIVATE / 'catalog_translation_cache.json', 48, args.model)
        for row, listing, _, _ in candidates:
            official_names = {key: value for key, value in listing.get('names', {}).items() if value}
            row.update(official_names)
            if row.get('machine_translated_names'):
                row['machine_translated_names'] = [key for key in row['machine_translated_names']
                                                   if key not in official_names]
    existing_max = max(r['catalog_index'] for r in existing)
    rows, tasks = expand_variants(candidates, existing_max + 1, verified_photos)
    if args.sale_options:
        extra_rows, sale_stats = apply_sale_options(existing + rows, reviewed_options, PRIVATE / 'variant_source_cache')
        rows.extend(extra_rows)
        updates.update(sale_stats)
        print('Verified sale options:', dict(sale_stats), flush=True)
    tasks = prior_tasks + tasks
    tasks.sort(key=lambda task: task[0].get('release_date') or '', reverse=True)
    with ThreadPoolExecutor(max_workers=5) as pool:
        for i, ((row, _, role), result) in enumerate(zip(tasks, pool.map(download_primary, [x[1] for x in tasks])), 1):
            if result:
                row.update(image_url=result[0], local_image_path=result[1], image_role=role)
                if row['catalog_index'] <= existing_max:
                    updates['existing_photos_added'] += 1
                    if row.get('catalog_role') == 'variant':
                        updates['existing_variant_photos_added'] += 1
            if i % 100 == 0:
                print(f'Product photos: {i}/{len(tasks)}', flush=True)
    for row in rows:
        if not all(row.get(field) for field in ('name_ko', 'name_ja', 'name_en', 'name_zh', 'name_zh_hant')):
            raise SystemExit('Missing localized name')
    final = existing + rows
    duplicates = duplicate_summary(final)
    if duplicates['duplicate_groups']:
        raise SystemExit(f'Duplicate identities: {duplicates}')
    generated = dt.datetime.now(dt.timezone.utc).isoformat().replace('+00:00', 'Z')
    backup = PRIVATE / f'catalog_before_chiikawa_refresh_{generated.replace(":", "-")}.json'
    backup.write_bytes(CATALOG.read_bytes())
    meta = build_public_catalog_meta(final, fields=CATALOG_FIELDS, generated_at=generated)
    payload.update(items=final, total_items=len(final), meta=meta)
    CATALOG.write_text(json.dumps(payload, ensure_ascii=False, separators=(',', ':'))+'\n', encoding='utf-8')
    META.write_text(json.dumps(meta, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
    summary = {'official_listings_added': len(candidates), 'new_records': len(rows),
               'new_individual_variants': sum(r.get('catalog_role') == 'variant' for r in rows),
               'new_visible_products': sum(r.get('catalog_role') != 'collection_parent' for r in rows),
               'new_product_photos': sum(r['image_role'] == 'product' for r in rows),
               'new_reference_photos': sum(r['image_role'] == 'reference' for r in rows),
               'new_photos_pending': sum(r['image_role'] == 'unverified' for r in rows),
               'total_visible_products': sum(r.get('catalog_role') != 'collection_parent' for r in final),
               **updates}
    (PRIVATE / 'chiikawa_refresh_summary.json').write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding='utf-8')
    print(summary, flush=True)


if __name__ == '__main__':
    main()
