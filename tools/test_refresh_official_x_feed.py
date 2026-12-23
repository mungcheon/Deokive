import unittest
from unittest.mock import patch

from tools.refresh_official_x_feed import fetch_heading, merge_references


class OfficialXFeedTests(unittest.TestCase):
    def test_keeps_only_allowlisted_ids_and_merges_prior_deployment(self):
        config = {'version': 1, 'accounts': {'Market': 'chiikawa'},
                  'posts': {'Market': ['2131000000000000000']}}
        payload = {
            'includes': {
                'users': [{'id': '1', 'username': 'market'}, {'id': '2', 'username': 'else'}],
                'media': [
                    {'media_key': 'second', 'type': 'photo', 'url': 'https://pbs.twimg.com/media/second.jpg'},
                    {'media_key': 'video', 'type': 'video', 'url': 'https://pbs.twimg.com/media/video.jpg'},
                    {'media_key': 'external', 'type': 'photo', 'url': 'https://other.example/media/other.jpg'},
                    {'media_key': 'first', 'type': 'photo', 'url': 'https://pbs.twimg.com/media/first.jpg'},
                ],
            },
            'data': [
                {'id': '2132000000000000000', 'author_id': '1', 'text': 'Description',
                 'article': {'title': 'Article heading'},
                 'attachments': {'media_keys': ['video', 'external', 'first', 'second']}},
                {'id': '2131000000000000000', 'author_id': '1', 'possibly_sensitive': True,
                 'attachments': {'media_keys': ['first']}},
                {'id': '2133000000000000000', 'author_id': '2', 'attachments': {'media_keys': ['first']}},
                {'id': 'invalid', 'author_id': '1'},
            ],
        }
        previous = {'posts': {'MARKET': ['2130000000000000000', '2131000000000000000', '2132000000000000000'],
                              'else': ['2134000000000000000']},
                    'titles': {'2130000000000000000': 'Previous heading',
                               '2132000000000000000': 'Old article heading',
                               '2134000000000000000': 'Unlisted heading'},
                    'titleTranslations': {
                        '2130000000000000000': {'ko': '이전 제목'},
                        '2132000000000000000': {'ko': '오래된 제목'},
                        '2134000000000000000': {'ko': '외부 계정 제목'},
                    },
                    'photos': {'2130000000000000000': 'https://pbs.twimg.com/media/previous.jpg',
                               '2131000000000000000': 'https://pbs.twimg.com/media/sensitive.jpg',
                               '2134000000000000000': 'https://pbs.twimg.com/media/unlisted.jpg'}}
        result = merge_references(config, payload, previous)
        self.assertEqual(result['posts'], {'Market': [
            '2132000000000000000', '2131000000000000000', '2130000000000000000',
        ]})
        self.assertEqual(result['titles'], {'2132000000000000000': 'Article heading',
                                            '2130000000000000000': 'Previous heading'})
        self.assertEqual(result['titleTranslations'], {
            '2130000000000000000': {'ko': '이전 제목'},
        })
        self.assertEqual(result['photos'], {
            '2132000000000000000': 'https://pbs.twimg.com/media/first.jpg',
            '2130000000000000000': 'https://pbs.twimg.com/media/previous.jpg',
        })

    @patch('tools.refresh_official_x_feed.read_json')
    def test_public_heading_uses_first_content_line_from_the_expected_author(self, read_json):
        read_json.return_value = {
            'author_url': 'https://x.com/market',
            'html': '<blockquote><p>#New<br>Goods &amp; events<br>Rest of post</p></blockquote>',
        }
        self.assertEqual(fetch_heading('Market', '2131000000000000000'), 'Goods & events')
        self.assertEqual(fetch_heading('Other', '2131000000000000000'), '')


if __name__ == '__main__':
    unittest.main()
