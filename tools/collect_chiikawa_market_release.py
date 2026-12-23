"""Read public release collection pages and match official localized titles by product handle."""
from __future__ import annotations

import argparse
import datetime as dt
import json
import re
import time
from pathlib import Path
from urllib.parse import urljoin, urlsplit

from bs4 import BeautifulSoup
import requests

MARKET = 'https://chiikawamarket.jp'
LANGUAGES = {'ja': '', 'ko': '/ko', 'en': '/en', 'zh': '/zh-hans'}


def read_collection(session, collection, language):
    path = f'{LANGUAGES[language]}/collections/{collection}'
    entries, page = {}, 1
    while True:
        url = MARKET + path + (f'?page={page}' if page > 1 else '')
        response = session.get(url, timeout=25)
        if response.status_code == 429:
            raise RuntimeError('Official collection rate limit reached; stop fetching and retry later.')
        if response.status_code == 404:
            break
        response.raise_for_status()
        if urlsplit(response.url).path.rstrip('/') != path:
            break
        soup = BeautifulSoup(response.content, 'html.parser')
        cards = soup.select('#product-grid .card-wrapper')
        if not cards:
            break
        for card in cards:
            anchor = card.select_one('.card__heading a[href]')
            if anchor is None or '/products/' not in anchor['href']:
                continue
            handle = urlsplit(anchor['href']).path.rsplit('/products/', 1)[1]
            title = re.sub(r'\s+', ' ', anchor.get_text(' ', strip=True))
            if not title:
                continue
            entry = {'name': title, 'url': urljoin(MARKET, anchor['href'])}
            if language == 'ja':
                price_text = next((p.get_text(' ', strip=True) for p in card.select('.price-item--regular') if re.search(r'¥\s*[\d,]+', p.get_text())), '')
                price = re.search(r'¥\s*([\d,]+)', price_text)
                if not price:
                    continue
                image = card.select_one('.card__media img[src]') or card.select_one('img[src]')
                entry.update(price=int(price[1].replace(',', '')), **{'from': 'から' in price_text},
                             image=urljoin(MARKET, image['src']) if image else None,
                             date=collection.removeprefix('pre'))
            entries[handle] = entry
        pages = [int(match[1]) for a in soup.select('a[href]')
                 if (match := re.search(r'[?&]page=(\d+)', a['href'])) and path in a['href']]
        if not pages or max(pages) <= page:
            break
        page += 1
        time.sleep(0.35)
    return entries


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--start', required=True, type=dt.date.fromisoformat)
    parser.add_argument('--end', required=True, type=dt.date.fromisoformat)
    parser.add_argument('--output', required=True, type=Path)
    parser.add_argument('--extra-collection', action='append', default=[])
    args = parser.parse_args()
    dates = []
    day = args.start
    while day <= args.end:
        dates.append(day.strftime('%Y%m%d'))
        day += dt.timedelta(days=7)
    dates = sorted(set(dates + args.extra_collection), reverse=True)
    cache = json.loads(args.output.read_text(encoding='utf-8')) if args.output.exists() else {}
    session = requests.Session()
    session.headers.update({'User-Agent': 'Mozilla/5.0'})
    for collection in dates:
        for language in LANGUAGES:
            key = f'{collection}:{language}'
            if key in cache:
                continue
            if language != 'ja' and not cache.get(f'{collection}:ja'):
                continue
            try:
                cache[key] = read_collection(session, collection, language)
            except requests.RequestException as error:
                print(f'{key}: request unavailable ({type(error).__name__})', flush=True)
                continue
            except RuntimeError as error:
                print(str(error), flush=True)
                return
            args.output.write_text(json.dumps(cache, ensure_ascii=False), encoding='utf-8')
            print(f'{key}: {len(cache[key])}', flush=True)
            time.sleep(0.35)


if __name__ == '__main__':
    main()
