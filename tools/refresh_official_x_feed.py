"""Refresh public X post references, headings, and list photos."""
from __future__ import annotations

import argparse
import json
import os
import re
import sys
from concurrent.futures import ThreadPoolExecutor
from html.parser import HTMLParser
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import urlencode, urlsplit
from urllib.request import Request, urlopen

SEARCH = 'https://api.x.com/2/tweets/search/recent'
OEMBED = 'https://publish.x.com/oembed'
POST_ID = re.compile(r'[1-9][0-9]{15,19}')
HANDLE = re.compile(r'[A-Za-z0-9_]{1,15}')
PHOTO_PATH = re.compile(r'/media/[A-Za-z0-9_-]+(?:\.[A-Za-z0-9]+)?')
RETAIN_PER_ACCOUNT = 60


def read_json(target, headers=None):
    with urlopen(Request(target, headers=headers or {}), timeout=20) as response:
        return json.load(response)


def is_photo_url(value):
    if not isinstance(value, str) or len(value) > 2048:
        return False
    try:
        url = urlsplit(value)
    except ValueError:
        return False
    return (url.scheme == 'https' and url.netloc == 'pbs.twimg.com'
            and PHOTO_PATH.fullmatch(url.path) is not None)


def heading_from_text(text):
    for line in text.splitlines():
        line = re.sub(r'(?:https?://|pic\.twitter\.com/)\S+', '', line).strip()
        if re.search(r'\w', re.sub(r'[＃#]\w+', '', line)):
            return line[:240].rstrip()
    return ''


class PostParagraph(HTMLParser):
    def __init__(self):
        super().__init__()
        self.reading = False
        self.finished = False
        self.parts = []

    def handle_starttag(self, tag, attrs):
        if tag == 'p' and not self.finished:
            self.reading = True
        if tag == 'br' and self.reading:
            self.parts.append('\n')

    def handle_endtag(self, tag):
        if tag == 'p' and self.reading:
            self.reading = False
            self.finished = True

    def handle_data(self, data):
        if self.reading:
            self.parts.append(data)


def fetch_heading(handle, post_id):
    params = {'url': f'https://x.com/{handle}/status/{post_id}',
              'omit_script': 'true', 'hide_thread': 'true', 'dnt': 'true'}
    try:
        payload = read_json(f'{OEMBED}?{urlencode(params)}')
        author = urlsplit(payload['author_url'])
        if (author.scheme != 'https' or author.netloc not in ('x.com', 'twitter.com')
                or author.path.rstrip('/').lower() != '/' + handle.lower()):
            return ''
        html = PostParagraph()
        html.feed(payload['html'])
    except (OSError, KeyError, TypeError, ValueError):
        return ''
    return heading_from_text(''.join(html.parts))


def merge_references(config, payload, previous=None):
    accounts = {key.lower(): key for key in config['accounts']}
    refs = {key: set() for key in config['accounts']}
    titles = {}
    photos = {}
    for source in (config, previous or {}):
        stored_titles = source.get('titles', {})
        stored_photos = source.get('photos', {})
        for handle, ids in source.get('posts', {}).items():
            handle = accounts.get(handle.lower())
            if handle and isinstance(ids, list):
                for post_id in ids:
                    if not isinstance(post_id, str) or not POST_ID.fullmatch(post_id):
                        continue
                    refs[handle].add(post_id)
                    title = stored_titles.get(post_id)
                    if isinstance(title, str) and title.strip():
                        titles[post_id] = title.strip()
                    photo = stored_photos.get(post_id)
                    if is_photo_url(photo):
                        photos[post_id] = photo

    includes = payload.get('includes', {})
    users = {user['id']: accounts.get(user['username'].lower())
             for user in includes.get('users', [])}
    photo_urls = {media['media_key']: media['url'] for media in includes.get('media', [])
                  if media.get('type') == 'photo' and is_photo_url(media.get('url'))}
    for post in payload.get('data', []):
        handle = users.get(post.get('author_id'))
        post_id = post.get('id')
        if handle and isinstance(post_id, str) and POST_ID.fullmatch(post_id):
            refs[handle].add(post_id)
            article = post.get('article') or {}
            note = post.get('note_tweet') or post.get('note_post') or {}
            article_title = article.get('title') or post.get('article_title')
            title = (article_title.strip() if isinstance(article_title, str) and article_title.strip()
                     else heading_from_text(note.get('text') or post.get('text') or ''))
            if title:
                titles[post_id] = title
            if post.get('possibly_sensitive'):
                photos.pop(post_id, None)
            else:
                attachments = (post.get('attachments') or {}).get('media_keys', [])
                photo = next((photo_urls[key] for key in attachments if key in photo_urls), None)
                if photo:
                    photos[post_id] = photo

    posts = {handle: sorted(ids, key=int, reverse=True)[:RETAIN_PER_ACCOUNT]
             for handle, ids in refs.items() if ids}
    retained_ids = [post_id for ids in posts.values() for post_id in ids]
    retained = set(retained_ids)
    translations = {}
    for source in (previous or {}, config):
        stored_titles = source.get('titles', {})
        stored_translations = source.get('titleTranslations')
        if not isinstance(stored_translations, dict):
            continue
        for post_id, labels in stored_translations.items():
            if (post_id not in retained or post_id not in titles
                    or stored_titles.get(post_id) != titles[post_id]
                    or not isinstance(labels, dict)):
                continue
            translations.setdefault(post_id, {}).update({
                language: name.strip()
                for language, name in labels.items()
                if language in ('ko', 'en', 'ja', 'zh_Hans', 'zh_Hant')
                and isinstance(name, str) and name.strip()
            })
    return dict(config, posts=posts,
                titles={post_id: titles[post_id] for post_id in retained_ids if post_id in titles},
                photos={post_id: photos[post_id] for post_id in retained_ids if post_id in photos},
                titleTranslations=translations)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--feed', type=Path, default=Path('assets/official_x_feed.json'))
    parser.add_argument('--previous-url')
    args = parser.parse_args()
    token = os.environ.get('X_BEARER_TOKEN', '').strip()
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
    params = {'query': query, 'max_results': '100',
              'expansions': 'author_id,attachments.media_keys',
              'tweet.fields': 'article,note_tweet,possibly_sensitive',
              'media.fields': 'type,url'}
    payload = {}
    if token:
        try:
            payload = read_json(f'{SEARCH}?{urlencode(params)}', {'Authorization': f'Bearer {token}'})
        except (HTTPError, URLError, TimeoutError, ValueError) as error:
            result = f'HTTP {error.code}' if isinstance(error, HTTPError) else 'request unavailable'
            print(f'::warning::X collection failed ({result}); using the available reference list.')
    updated = merge_references(config, payload, previous)
    missing = [(handle, post_id) for handle, ids in updated['posts'].items()
               for post_id in ids if post_id not in updated['titles']]
    with ThreadPoolExecutor(max_workers=4) as pool:
        for (_, post_id), title in zip(missing, pool.map(lambda item: fetch_heading(*item), missing)):
            if title:
                updated['titles'][post_id] = title
    tmp = args.feed.with_suffix('.tmp')
    tmp.write_text(json.dumps(updated, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    tmp.replace(args.feed)
    print(f'X references available: {sum(map(len, updated["posts"].values()))}, '
          f'headings available: {len(updated["titles"])}, '
          f'photos available: {len(updated["photos"])}')


if __name__ == '__main__':
    sys.exit(main())
