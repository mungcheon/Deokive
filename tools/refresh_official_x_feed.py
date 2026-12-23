"""Refresh public X post references through the official read-only API."""
from __future__ import annotations

import argparse
import json
import os
import re
import sys
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import urlencode
from urllib.request import Request, urlopen

SEARCH = 'https://api.x.com/2/tweets/search/recent'
POST_ID = re.compile(r'[1-9][0-9]{15,19}')
HANDLE = re.compile(r'[A-Za-z0-9_]{1,15}')
RETAIN_PER_ACCOUNT = 60


def read_json(target, headers=None):
    with urlopen(Request(target, headers=headers or {}), timeout=20) as response:
        return json.load(response)


def merge_references(config, payload, previous=None):
    accounts = {key.lower(): key for key in config['accounts']}
    refs = {key: set() for key in config['accounts']}
    for source in (config, previous or {}):
        for handle, ids in source.get('posts', {}).items():
            handle = accounts.get(handle.lower())
            if handle and isinstance(ids, list):
                refs[handle].update(id for id in ids if isinstance(id, str) and POST_ID.fullmatch(id))

    users = {user['id']: accounts.get(user['username'].lower())
             for user in payload.get('includes', {}).get('users', [])}
    for post in payload.get('data', []):
        handle = users.get(post.get('author_id'))
        id = post.get('id')
        if handle and isinstance(id, str) and POST_ID.fullmatch(id):
            refs[handle].add(id)

    return dict(config, posts={handle: sorted(ids, key=int, reverse=True)[:RETAIN_PER_ACCOUNT]
                               for handle, ids in refs.items() if ids})


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--feed', type=Path, default=Path('assets/official_x_feed.json'))
    parser.add_argument('--previous-url')
    args = parser.parse_args()
    token = os.environ.get('X_BEARER_TOKEN', '').strip()
    if not token:
        print('X collection skipped. Configure the repository secret to enable it.')
        return
    config = json.loads(args.feed.read_text(encoding='utf-8'))
    handles = list(config['accounts'])
    if not handles or any(not HANDLE.fullmatch(handle) for handle in handles):
        raise SystemExit('Invalid list of X handles')
    previous = None
    if args.previous_url:
        try:
            previous = read_json(args.previous_url)
        except (OSError, ValueError):
            print('Previous deployment unavailable; starting with checked-in references.')
    query = '(' + ' OR '.join(f'from:{handle}' for handle in handles) + ') -is:retweet -is:reply'
    params = {'query': query, 'max_results': '100', 'expansions': 'author_id'}
    try:
        payload = read_json(f'{SEARCH}?{urlencode(params)}', {'Authorization': f'Bearer {token}'})
    except (HTTPError, URLError, TimeoutError, ValueError) as error:
        result = f'HTTP {error.code}' if isinstance(error, HTTPError) else 'request unavailable'
        print(f'::warning::X collection failed ({result}); using the available reference list.')
        payload = {}
    updated = merge_references(config, payload, previous)
    tmp = args.feed.with_suffix('.tmp')
    tmp.write_text(json.dumps(updated, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    tmp.replace(args.feed)
    print(f'X references available: {sum(map(len, updated["posts"].values()))}')


if __name__ == '__main__':
    sys.exit(main())
