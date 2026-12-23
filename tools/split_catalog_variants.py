"""Expand confirmed collectible lineups into independent design records."""
from __future__ import annotations

import argparse
import datetime as dt
import json
import re
import unicodedata
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from shutil import copyfile

from catalog_public_meta import build_public_catalog_meta, duplicate_summary
from import_agent_goods_intake import CATALOG_FIELDS
from cache_catalog_images import _cache_name, _optimize_image_bytes


ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / 'data/catalog_public.json'
META = ROOT / 'data/catalog_public_meta.json'
PRIVATE = ROOT / '_local'
SOURCE_CACHE = PRIVATE / 'variant_source_cache'
COUNT = re.compile(r'(?:全|전|총|전체)\s*(\d+)\s*(?:種|종)')
BOX = re.compile(r'(?i)(?:1\s*BOX|\d+\s*個入|全\s*\d+\s*種\s*BOX|1\s*박스|컴플리트\s*세트|コンプリートセット)')
BONUS = re.compile(r'(?:特典|특전)[^）)】\]]{0,55}(?:全|전|총)\s*\d+\s*(?:種|종)')
KUJI_EXTRA_COUNTS = {11617: 3, 11632: 8, 11633: 3, 11634: 4}

# Indices are the original official product.js gallery order. Each list was
# checked against the actual images, excluding packaging, backs and lineup shots.
# None means the individual design photo is not verified.
PHOTO_INDEXES = {
    271: list(range(7)), 273: list(range(8)),
    285: [5, 8, 11, 14, 17, 20], 286: list(range(3, 11)),
    287: [5, 6, 7, 8], 291: list(range(6, 14)), 292: list(range(6, 14)),
    293: list(range(2, 10)), 296: list(range(4, 12)), 297: list(range(1, 7)),
    299: list(range(1, 9)), 306: [6, 8, 10, 12, 14, 16, 18, 20, 21, 23],
    307: [9, 11, 13, 14, 15, 16, 18, 19], 308: list(range(9, 17)),
    338: [5, 8, 11, 14, 17, 20, 23, 26], 503: list(range(2, 7)),
    2522: [5, 8, 11, 14, 17, 20], 2529: list(range(4, 20)), 2530: list(range(4, 14)),
    2565: list(range(5, 13)), 2567: list(range(7, 16)), 2636: list(range(1, 9)),
    2727: list(range(3, 22, 2)), 2728: list(range(3, 18, 2)),
    2729: [*range(4, 12), None, None], 2730: list(range(3, 12)),
    2731: list(range(4, 10)), 2732: list(range(3, 18, 2)),
    2749: list(range(6, 12)), 2808: list(range(5, 16, 2)),
    2906: list(range(2, 10)), 3114: [5, 7, 8, 9, 10, 11],
    3115: list(range(6, 14)), 3116: list(range(5, 11)), 3119: list(range(5, 11)),
    3276: list(range(1, 9)), 3735: list(range(5, 18)), 3740: list(range(5, 13)),
    3743: list(range(1, 12)), 3975: list(range(4, 19, 2)), 3977: list(range(3, 18, 2)),
    4097: list(range(5, 18)), 4254: list(range(7, 22, 2)),
    4479: list(range(3, 12)), 4481: list(range(3, 12)),
}

CHARACTERS = {
    '치이카와': ('Chiikawa', 'ちいかわ', '吉伊卡哇'),
    '하치와레': ('Hachiware', 'ハチワレ', '小八'),
    '우사기': ('Usagi', 'うさぎ', '乌萨奇'),
    '모몽가': ('Momonga', 'モモンガ', '飞鼠'),
    '쿠리만쥬': ('Kurimanju', 'くりまんじゅう', '栗子馒头'),
    '랏코': ('Rakko', 'ラッコ', '海獭'),
    '시사': ('Shisa', 'シーサー', '狮萨'),
    '헌책방': ('Kani', '古本屋', '古本屋'),
    '세이렌': ('Siren', 'セイレーン', '塞壬'),
}
STANDARD_EIGHT = ['치이카와', '하치와레', '우사기', '모몽가', '쿠리만쥬', '랏코', '시사', '헌책방']
STANDARD_SIX = ['치이카와', '하치와레', '우사기', '모몽가', '쿠리만쥬', '시사']
CHARACTER_ORDER = {key: STANDARD_EIGHT for key in (286, 291, 292, 293, 296, 2565, 3115, 3276)}
CHARACTER_ORDER.update({
    271: ['하치와레', '치이카와', '우사기', '모몽가', '랏코', '시사', '쿠리만쥬'],
    273: ['우사기', '치이카와', '하치와레', '모몽가', '쿠리만쥬', '랏코', '시사', '헌책방'],
    285: STANDARD_SIX, 2522: STANDARD_SIX,
    297: ['치이카와', '치이카와', '하치와레', '하치와레', '우사기', '우사기'],
    299: ['치이카와', '하치와레', '우사기', '모몽가', '치이카와', '하치와레', '우사기', '헌책방'],
    503: ['치이카와', '치이카와', '치이카와', '하치와레', '하치와레'],
    2728: ['치이카와', '하치와레', '우사기', '모몽가', '쿠리만쥬', '시사', '랏코', '헌책방'],
    2729: [*STANDARD_EIGHT, None, None],
    2732: ['치이카와', '하치와레', '우사기', '모몽가', '쿠리만쥬', '시사', '랏코', '헌책방'],
    2749: ['세이렌'] * 6, 3116: ['치이카와'] * 6, 3119: ['하치와레'] * 6,
    3114: ['치이카와', '하치와레', '우사기', '모몽가', '쿠리만쥬', '시사'],
    3740: ['치이카와', '하치와레', '치이카와', '하치와레', '우사기', '모몽가', '쿠리만쥬', '시사'],
    3743: ['치이카와', '하치와레', '우사기', '모몽가', '치이카와', '하치와레', '우사기', '랏코', '치이카와', '쿠리만쥬', '시사'],
    3975: ['치이카와', '하치와레', '우사기', '모몽가', '쿠리만쥬', '시사', '랏코', '헌책방'],
    3977: ['치이카와', '하치와레', '우사기', '모몽가', '쿠리만쥬', '시사', '랏코', '헌책방'],
})
SPECIAL_LABELS = {
    503: [
        ('치이카와 토벌봉', 'Chiikawa Punishment Stick', 'ちいかわ（討伐棒）', '吉伊卡哇（讨伐棒）'),
        ('치이카와 사탕', 'Chiikawa Candy', 'ちいかわ（キャンディ）', '吉伊卡哇（糖果）'),
        ('치이카와 메론빵', 'Chiikawa Melon Bread', 'ちいかわ（メロンパン）', '吉伊卡哇（菠萝包）'),
        ('하치와레 토벌봉', 'Hachiware Punishment Stick', 'ハチワレ（討伐棒）', '小八（讨伐棒）'),
        ('하치와레 라멘', 'Hachiware Ramen', 'ハチワレ（ラーメン）', '小八（拉面）'),
    ],
}


def group_key(url):
    return url.rstrip('/').replace('/ko/products/', '/products/').replace('/ja/products/', '/products/')


def confirmed_count(row, original, details):
    title = unicodedata.normalize('NFKC', (details or {}).get('title') or original.get('name_ja') or original.get('name_ko') or '')
    found = {int(n) for n in COUNT.findall(title) if 2 <= int(n) <= 20}
    if len(found) != 1 or BONUS.search(title):
        return None
    if not details and not row.get('source_url'):
        return None
    return found.pop()


def unit_price(details, row, explicit_box):
    if details:
        variants = details.get('variants', [])
        single = next((item for item in variants if '単品' in item.get('title', '')), None)
        if single and isinstance(single.get('price'), int):
            return single['price'] // 100
        if len(variants) == 1 and not explicit_box and isinstance(variants[0].get('price'), int):
            return variants[0]['price'] // 100
    return None


def design_base_name(title):
    title = re.sub(
        r'(?i)(?<![A-Za-z0-9])1\s*(?:BOX|박스|盒|袋|bag)\s*'
        r'(?:\d+\s*(?:個入|パック入|팩입|개입|개|件|个|包|pcs|pieces|packs))?',
        '', title,
    )
    title = re.sub(r'\(\s*\)|（\s*）', '', title)
    return re.sub(r'(?i)((?:全|전|총)\s*\d+\s*(?:種|종))\s*BOX', r'\1', title).strip()


def design_names(parent, number, count, character=None, special=None):
    fields = ('name_ko', 'name_en', 'name_ja', 'name_zh')
    suffixes = (f'개별 디자인 {number:02d}/{count}', f'Individual design {number:02d}/{count}',
                f'個別デザイン {number:02d}/{count}', f'单品款式 {number:02d}/{count}')
    if special:
        suffixes = tuple(f'{suffix} ({label})' for suffix, label in zip(suffixes, special))
    elif character in CHARACTERS:
        labels = (character, *CHARACTERS[character])
        suffixes = tuple(f'{suffix} ({label})' for suffix, label in zip(suffixes, labels))
    return {field: f'{design_base_name(parent[field])} / {suffix}'
            for field, suffix in zip(fields, suffixes)}


def download_primary(url):
    import requests
    url = 'https:' + url if url.startswith('//') else url
    if not url.startswith('https://'):
        return None
    target = ROOT / 'assets/catalog_images' / _cache_name(url)
    if not target.is_file():
        try:
            resized = url + ('&' if '?' in url else '?') + 'width=960'
            response = requests.get(resized, headers={'User-Agent': 'Mozilla/5.0'}, timeout=20)
            response.raise_for_status()
            success, _ = _optimize_image_bytes(response.content, target, 960, 88)
            if not success:
                return None
        except requests.RequestException:
            return None
    deployed = ROOT / 'assets' / target.relative_to(ROOT)
    deployed.parent.mkdir(parents=True, exist_ok=True)
    if not deployed.is_file():
        copyfile(target, deployed)
    return url, target.relative_to(ROOT).as_posix()


def expand(rows, originals, *, download=True):
    source_counts = Counter(group_key(row['source_url']) for row in rows if row.get('source_url'))
    existing_groups = {row.get('variant_group_key') for row in rows if row.get('variant_group_key')}
    next_index = max(row['catalog_index'] for row in rows) + 1
    children, pending_images, report = [], [], []
    for row in rows:
        url = row.get('source_url') or ''
        if not url or re.search(r'/goods/?$|/shop/?$', url):
            continue
        key = group_key(url)
        prize_count = KUJI_EXTRA_COUNTS.get(row['catalog_index'])
        if prize_count:
            key += f'#prize-{row["catalog_index"]}'
        if key in existing_groups or (not prize_count and source_counts[key] != 1):
            continue
        original = originals.get(row['catalog_index'], row)
        cache = SOURCE_CACHE / f'{row["catalog_index"]}.json'
        details = json.loads(cache.read_text(encoding='utf-8')) if cache.is_file() else None
        count = prize_count or confirmed_count(row, original, details)
        if count is None:
            continue
        # A full box is a distinct purchasable set; an assortment-only entry is
        # retained as source data but omitted from the catalog browse list.
        title = unicodedata.normalize('NFKC', (details or {}).get('title') or original.get('name_ja') or '')
        box_option = next((option for option in (details or {}).get('variants', [])
                           if re.search(r'(?i)\bBOX\b', option.get('title', ''))), None)
        explicit_box = not prize_count and (bool(BOX.search(title)) or box_option is not None)
        price = row.get('official_price_jpy') if prize_count else unit_price(details, row, explicit_box)
        images = (details or {}).get('images', [])
        photo_indexes = PHOTO_INDEXES.get(row['catalog_index'], [])
        if len(photo_indexes) != count:
            photo_indexes = [None] * count
        names = CHARACTER_ORDER.get(row['catalog_index'], [None] * count)
        if len(names) != count:
            names = [None] * count
        base = dict(row)
        row.update(catalog_role='box' if explicit_box else 'collection_parent',
                   variant_group_key=key, variant_index=0, variant_count=count)
        if box_option and isinstance(box_option.get('price'), int):
            row['official_price_jpy'] = box_option['price'] // 100
            row['official_price_krw'] = None
            for field, label in (('name_ko', '박스'), ('name_en', 'Full box'), ('name_ja', 'BOX'), ('name_zh', '整盒'), ('name_zh_hant', '整盒')):
                row[field] = f'{row[field]} / {label}'
        if not explicit_box and row.get('image_url'):
            row['image_role'] = 'reference'
        for number in range(1, count + 1):
            character = names[number - 1]
            special = SPECIAL_LABELS.get(row['catalog_index'], [None] * count)[number - 1]
            child = dict(row)
            child.update(design_names(base, number, count, character, special),
                         catalog_index=next_index, catalog_role='variant', variant_index=number,
                         character_name=character or '미확인', collection_barcode=row.get('barcode'),
                         barcode=None, official_price_jpy=price, official_price_krw=None,
                         image_url=None, local_image_path=None, image_role='unverified', name_aliases=[])
            child['name_zh_hant'] = None
            children.append(child)
            next_index += 1
            index = photo_indexes[number - 1]
            if index is not None and index < len(images):
                pending_images.append((child, images[index]))
        existing_groups.add(key)
        report.append({'parent': row['catalog_index'], 'variant_count': count,
                       'official_page_cached': bool(details), 'individual_price_jpy': price,
                       'verified_photo_count': sum(index is not None for index in photo_indexes)})

    if download and pending_images:
        with ThreadPoolExecutor(max_workers=6) as pool:
            for i, ((child, _), result) in enumerate(zip(pending_images, pool.map(download_primary, [url for _, url in pending_images])), 1):
                if result:
                    child.update(image_url=result[0], local_image_path=result[1], image_role='product')
                if i % 50 == 0:
                    print(f'Product images: {i}/{len(pending_images)}', flush=True)
    from opencc import OpenCC
    converter = OpenCC('s2t')
    for child in children:
        child['name_zh_hant'] = converter.convert(child['name_zh'])
    return rows + children, report, children


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--write', action='store_true')
    args = parser.parse_args()
    payload = json.loads(CATALOG.read_text(encoding='utf-8'))
    original_path = min(PRIVATE.glob('catalog_before_localization_*.json'), key=lambda p: p.stat().st_mtime)
    originals = {row['catalog_index']: row for row in json.loads(original_path.read_text(encoding='utf-8'))['items']}
    rows, report, children = expand(payload['items'], originals, download=args.write)
    print('Lineups:', len(report), 'variants:', len(children), 'individual photo candidates:', sum(x['verified_photo_count'] for x in report), flush=True)
    if not args.write:
        return
    counts = duplicate_summary(rows)
    if counts['duplicate_groups']:
        raise SystemExit(f'Duplicate identities remain: {counts}')
    fields = ['name_ko', 'name_en', 'name_ja', 'name_zh', 'name_zh_hant']
    if any(not row.get(field) for row in rows for field in fields):
        raise SystemExit('Missing localized product names')
    generated = dt.datetime.now(dt.timezone.utc).isoformat().replace('+00:00', 'Z')
    backup = PRIVATE / f'catalog_before_variant_split_{generated.replace(":", "-")}.json'
    backup.write_bytes(CATALOG.read_bytes())
    meta = build_public_catalog_meta(rows, fields=CATALOG_FIELDS, generated_at=generated)
    payload.update(items=rows, total_items=len(rows), meta=meta)
    CATALOG.write_text(json.dumps(payload, ensure_ascii=False, separators=(',', ':')) + '\n', encoding='utf-8')
    META.write_text(json.dumps(meta, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    summary = {'lineups': len(report), 'new_variants': len(children), 'individual_photos': sum(x.get('image_role') == 'product' for x in children),
               'individual_photos_pending': sum(x.get('image_role') != 'product' for x in children),
               'visible_products': sum(x.get('catalog_role') != 'collection_parent' for x in rows), 'lineup_details': report}
    (PRIVATE / 'catalog_variant_split_report.json').write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding='utf-8')
    print({k: v for k, v in summary.items() if k != 'lineup_details'}, flush=True)


if __name__ == '__main__':
    main()
