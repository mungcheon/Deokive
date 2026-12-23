"""Precompute product names locally; keep one catalog record per product."""
from __future__ import annotations

import argparse
import datetime as dt
import json
import re
from collections import defaultdict
from pathlib import Path

from catalog_public_meta import build_public_catalog_meta
from import_agent_goods_intake import CATALOG_FIELDS


ROOT = Path(__file__).resolve().parents[1]
PUBLIC_CATALOG = ROOT / 'data/catalog_public.json'
PUBLIC_META = ROOT / 'data/catalog_public_meta.json'
PRIVATE = ROOT / '_local'
HANGUL = re.compile(r'[\uac00-\ud7a3]')
JAPANESE = re.compile(r'[\u3040-\u30ff\u3400-\u9fff]')
# Preserve the known franchise and character names in machine-translated titles.
GLOSSARY = [
    ('치이카와', 'ちいかわ', 'Chiikawa', '吉伊卡哇'),
    ('하치와레', 'ハチワレ', 'Hachiware', '小八'),
    ('우사기', 'うさぎ', 'Usagi', '乌萨奇'),
    ('모몽가', 'モモンガ', 'Momonga', '飞鼠'),
    ('쿠리만쥬', 'くりまんじゅう', 'Kurimanju', '栗子馒头'),
    ('랏코', 'ラッコ', 'Rakko', '海獭'),
    ('시사', 'シーサー', 'Shisa', '狮萨'),
    ('단간론파', 'ダンガンロンパ', 'Danganronpa', '弹丸论破'),
    ('포켓몬', 'ポケモン', 'Pokémon', '宝可梦'),
    ('원피스', 'ワンピース', 'ONE PIECE', '航海王'),
    ('드래곤볼', 'ドラゴンボール', 'Dragon Ball', '龙珠'),
    ('귀멸의 칼날', '鬼滅の刃', 'Demon Slayer', '鬼灭之刃'),
    ('나의 히어로 아카데미아', '僕のヒーローアカデミア', 'My Hero Academia', '我的英雄学院'),
    ('주술회전', '呪術廻戦', 'Jujutsu Kaisen', '咒术回战'),
    ('하이큐', 'ハイキュー', 'Haikyu', '排球少年'),
    ('장송의 프리렌', '葬送のフリーレン', 'Frieren', '葬送的芙莉莲'),
    ('이치방쿠지', '一番くじ', 'Ichiban Kuji', '一番赏'),
    ('마스코트', 'マスコット', 'Mascot', '吉祥物'),
    ('아크릴 스탠드', 'アクリルスタンド', 'Acrylic Stand', '亚克力立牌'),
    ('아크스타', 'アクスタ', 'Acrylic Stand', '亚克力立牌'),
    ('캔뱃지', '缶バッジ', 'Can Badge', '吧唧'),
    ('인형', 'ぬいぐるみ', 'Plush', '毛绒玩偶'),
    ('피규어', 'フィギュア', 'Figure', '手办'),
    ('키링', 'キーホルダー', 'Keychain', '钥匙扣'),
    ('쿠지', 'くじ', 'Lottery', '抽奖'),
    ('아크릴 키홀더', 'アクリルキーホルダー', 'Acrylic Keychain', '亚克力钥匙扣'),
    ('아크릴 참', 'アクリルチャーム', 'Acrylic Charm', '亚克力挂件'),
    ('클리어파일', 'クリアファイル', 'Clear File', '透明文件夹'),
    ('클리어 카드', 'クリアカード', 'Clear Card', '透明卡片'),
    ('홀로그램', 'ホログラム', 'Holographic', '镭射'),
    ('파우치', 'ポーチ', 'Pouch', '收纳包'),
    ('쿠션', 'クッション', 'Cushion', '抱枕'),
    ('타월', 'タオル', 'Towel', '毛巾'),
    ('페이스 타월', 'フェイスタオル', 'Face Towel', '面巾'),
    ('바스 타월', 'バスタオル', 'Bath Towel', '浴巾'),
    ('스티커', 'ステッカー', 'Sticker', '贴纸'),
    ('씰', 'シール', 'Sticker', '贴纸'),
    ('머그컵', 'マグカップ', 'Mug', '马克杯'),
    ('카드', 'カード', 'Card', '卡片'),
    ('엽서', 'ポストカード', 'Postcard', '明信片'),
    ('캔버스', 'キャンバス', 'Canvas', '画布'),
    ('컬렉션', 'コレクション', 'Collection', '系列'),
    ('가방', 'バッグ', 'Bag', '包'),
    ('토트백', 'トートバッグ', 'Tote Bag', '托特包'),
    ('포셰트', 'ポシェット', 'Pochette', '随身小包'),
    ('클리어', 'クリア', 'Clear', '透明'),
    ('플레이트', 'プレート', 'Plate', '盘子'),
    ('볼펜', 'ボールペン', 'Ballpoint Pen', '圆珠笔'),
    ('메모', 'メモ', 'Memo', '便签'),
    ('노트', 'ノート', 'Notebook', '笔记本'),
    ('러버 스트랩', 'ラバーストラップ', 'Rubber Strap', '橡胶挂绳'),
    ('러버', 'ラバー', 'Rubber', '橡胶'),
    ('미니', 'ミニ', 'Mini', '迷你'),
    ('세트', 'セット', 'Set', '套装'),
    ('랜덤', 'ランダム', 'Random', '随机'),
    ('블라인드', 'ブラインド', 'Blind Box', '盲盒'),
    ('추가 판매', '追加販売', 'Additional Sale', '追加销售'),
    ('라스트원', 'ラストワン', 'Last One', '最后赏'),
    ('레스토랑', 'レストラン', 'Restaurant', '餐厅'),
    ('베이커리', 'ベーカリー', 'Bakery', '面包店'),
    ('매지컬', 'まじかる', 'Magical', '魔法'),
    ('초밥', '寿司', 'Sushi', '寿司'),
    ('도쿄 기념품', '東京みやげ', 'Tokyo Souvenir', '东京伴手礼'),
    ('고양이', 'ねこ', 'Cat', '猫'),
    ('크레페', 'クレープ', 'Crepe', '可丽饼'),
    ('마스코트 인형', 'マスコットぬいぐるみ', 'Mascot Plush', '毛绒挂件'),
]
LANG_INDEX = {'ko': 0, 'ja': 1, 'en': 2, 'zh': 3}
LANG_FIELDS = {'ko': 'name_ko', 'ja': 'name_ja', 'en': 'name_en', 'zh': 'name_zh'}
SEPARATOR = re.compile(r'(\s+[/–-]\s+|[()/（）])')


def japanese_display_name(value: str) -> bool:
    return bool(JAPANESE.search(value)) and not HANGUL.search(value)


def merge_verified_duplicates(rows: list[dict]) -> tuple[list[dict], list[dict]]:
    """Only merge a Korean/Japanese pair with an identical official variant photo."""
    groups = defaultdict(list)
    for row in rows:
        if row.get('source_url') and row.get('image_url') and row.get('source_store'):
            key = (row['source_store'], row['source_url'], row['image_url'], row.get('character_name'))
            groups[key].append(row)
    dropped = set()
    report = []
    for group in groups.values():
        if len(group) != 2:
            continue
        korean = [row for row in group if HANGUL.search(row['name_ko']) and not JAPANESE.search(row['name_ko'])]
        japanese = [row for row in group if japanese_display_name(row['name_ko'])]
        if len(korean) != 1 or len(japanese) != 1:
            continue
        keep, other = korean[0], japanese[0]
        if any(keep.get(key) and other.get(key) and keep[key] != other[key]
               for key in ('barcode', 'official_price_jpy', 'official_price_krw', 'release_date', 'local_image_path')):
            continue
        rank_ko = re.match(r'^([A-Z])상', keep['name_ko'])
        rank_ja = re.match(r'^([A-Z])(?:賞|\s)', other.get('name_ja') or '')
        if not rank_ko or not rank_ja or rank_ko.group(1) != rank_ja.group(1):
            continue
        for key, value in other.items():
            if keep.get(key) in (None, '') and value not in (None, ''):
                keep[key] = value
        keep['name_aliases'] = list(dict.fromkeys([*(keep.get('name_aliases') or []), other['name_ko'], other.get('name_ja') or '']))
        keep['name_aliases'] = [name for name in keep['name_aliases'] if name]
        dropped.add(other['catalog_index'])
        report.append({'kept': keep['catalog_index'], 'removed': other['catalog_index']})
    return [row for row in rows if row['catalog_index'] not in dropped], report


def source_language(text: str) -> str:
    h = len(HANGUL.findall(text))
    j = len(JAPANESE.findall(text))
    return 'ja' if j > h else 'ko' if h else 'en'


def title_parts(title: str, target: str, affiliation: str):
    """Split shared title segments and protected proper names for cached translation."""
    glossary = {}
    for names in GLOSSARY:
        if names[0] in ('하치와레', '우사기', '모몽가', '쿠리만쥬', '랏코', '시사') and '치이카와' not in affiliation:
            continue
        for alias in names[:3]:
            glossary[alias] = names[LANG_INDEX[target]]
    pattern = re.compile('(' + '|'.join(re.escape(key) for key in sorted(glossary, key=len, reverse=True)) + ')')
    parts = []
    for segment in SEPARATOR.split(title):
        if not segment:
            continue
        if SEPARATOR.fullmatch(segment):
            parts.append(segment)
            continue
        for piece in pattern.split(segment):
            if not piece:
                continue
            if piece in glossary:
                parts.append(glossary[piece])
                continue
            stripped = piece.strip()
            if not stripped or not re.search(r'[A-Za-z\uac00-\ud7a3\u3040-\u30ff\u3400-\u9fff]', stripped):
                parts.append(piece)
                continue
            src = source_language(stripped)
            if src == target:
                parts.append(piece)
            else:
                leading = piece[:len(piece) - len(piece.lstrip())]
                trailing = piece[len(piece.rstrip()):]
                if leading:
                    parts.append(leading)
                parts.append((src, target, stripped))
                if trailing:
                    parts.append(trailing)
    return parts


def choose_source(row: dict, target: str) -> str:
    korean = row.get('name_ko') or ''
    japanese = row.get('name_ja') or ''
    if target == 'ko':
        return korean
    if HANGUL.search(korean) and not JAPANESE.search(korean):
        return korean
    # Japanese product title is often the full official source title. Use the
    # longer canonical display title when the Japanese field is only a prize label.
    if japanese and len(japanese) >= len(korean) * 0.85 and JAPANESE.search(japanese):
        return japanese
    return korean or japanese or row.get('name_en') or ''


def translate_all(rows: list[dict], cache_path: Path, batch_size: int, model_dir: str) -> list[dict]:
    import torch
    from transformers import M2M100ForConditionalGeneration, M2M100Tokenizer
    from opencc import OpenCC

    cache = json.loads(cache_path.read_text(encoding='utf-8')) if cache_path.exists() else {}
    plans = []
    pending = defaultdict(set)
    for row in rows:
        for target, field in LANG_FIELDS.items():
            current = row.get(field) or ''
            needs_translation = not current or (target == 'ko' and JAPANESE.search(current))
            if not needs_translation:
                continue
            source = choose_source(row, target)
            if not source:
                continue
            parts = title_parts(source, target, row.get('affiliation') or '')
            plans.append((row, field, parts))
            for part in parts:
                if isinstance(part, tuple) and '\t'.join(part) not in cache:
                    pending[part[:2]].add(part[2])

    print('Translation segments to generate:', sum(map(len, pending.values())), flush=True)
    if pending:
        tokenizer = M2M100Tokenizer.from_pretrained(model_dir, local_files_only=True)
        model = M2M100ForConditionalGeneration.from_pretrained(
            model_dir, local_files_only=True, torch_dtype=torch.float16 if torch.cuda.is_available() else torch.float32,
        ).to('cuda' if torch.cuda.is_available() else 'cpu').eval()
        model.generation_config.early_stopping = False
        completed = 0
        for (src, target), texts in sorted(pending.items()):
            tokenizer.src_lang = src
            ordered = sorted(texts, key=lambda text: (len(text), text))
            for start in range(0, len(ordered), batch_size):
                batch = ordered[start:start + batch_size]
                tokens = tokenizer(batch, return_tensors='pt', padding=True, truncation=True, max_length=160).to(model.device)
                with torch.inference_mode():
                    predicted = model.generate(**tokens, forced_bos_token_id=tokenizer.get_lang_id(target),
                                               num_beams=2, max_new_tokens=min(96, max(18, tokens.input_ids.shape[1] * 2)))
                outputs = tokenizer.batch_decode(predicted, skip_special_tokens=True)
                for original, translated in zip(batch, outputs):
                    result = translated.strip()
                    if not original.endswith(('.', '。')):
                        result = result.rstrip('.。').rstrip()
                    cache['\t'.join((src, target, original))] = result or original
                completed += len(batch)
                if start == 0 or completed % (batch_size * 10) < batch_size or start + batch_size >= len(ordered):
                    cache_path.write_text(json.dumps(cache, ensure_ascii=False), encoding='utf-8')
                    print(f'{src}->{target}: {min(start + batch_size, len(ordered))}/{len(ordered)}; total {completed}', flush=True)
    cache_path.write_text(json.dumps(cache, ensure_ascii=False), encoding='utf-8')
    for row, field, parts in plans:
        old = row.get(field)
        result = ''
        for part in parts:
            value = cache['\t'.join(part)] if isinstance(part, tuple) else part
            if field == 'name_en' and result and value and result[-1].isalnum() and value[0].isalnum():
                result += ' '
            result += value
        result = re.sub(r'\s+', ' ', result).strip()
        if result and result != old:
            if old:
                row['name_aliases'] = list(dict.fromkeys([*(row.get('name_aliases') or []), old]))
            row[field] = result
            row.setdefault('machine_translated_names', []).append(field)
    simplified = OpenCC('t2s')
    traditional = OpenCC('s2t')
    for row in rows:
        if row.get('name_zh'):
            row['name_zh'] = simplified.convert(row['name_zh'])
            if not row.get('name_zh_hant'):
                row['name_zh_hant'] = traditional.convert(row['name_zh'])
    return rows


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--model', default='facebook/m2m100_418M')
    parser.add_argument('--batch-size', type=int, default=48)
    parser.add_argument('--write', action='store_true')
    args = parser.parse_args()
    payload = json.loads(PUBLIC_CATALOG.read_text(encoding='utf-8'))
    rows, merged = merge_verified_duplicates(payload['items'])
    print('Verified duplicate products merged:', len(merged), flush=True)
    rows = translate_all(rows, PRIVATE / 'catalog_translation_cache.json', args.batch_size, args.model)
    missing = {field: sum(not row.get(field) for row in rows) for field in LANG_FIELDS.values()}
    print('Language fields still missing:', missing, flush=True)
    if not args.write:
        return
    if any(missing.values()):
        raise SystemExit('Some product names are incomplete; catalog was not replaced.')
    timestamp = dt.datetime.now(dt.timezone.utc).replace(microsecond=0).isoformat().replace('+00:00', 'Z')
    backup = PRIVATE / f'catalog_before_localization_{timestamp.replace(":", "-")}.json'
    backup.write_bytes(PUBLIC_CATALOG.read_bytes())
    meta = build_public_catalog_meta(rows, fields=CATALOG_FIELDS, generated_at=timestamp)
    payload.update(items=rows, total_items=len(rows), meta=meta)
    PUBLIC_CATALOG.write_text(json.dumps(payload, ensure_ascii=False, separators=(',', ':')) + '\n', encoding='utf-8')
    PUBLIC_META.write_text(json.dumps(meta, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    (PRIVATE / 'catalog_localization_report.json').write_text(json.dumps({'merged': merged, 'rows': len(rows), 'missing': missing}, ensure_ascii=False, indent=2), encoding='utf-8')
    print('Catalog saved:', len(rows), 'products', flush=True)


if __name__ == '__main__':
    main()
