import unittest

from tools.refresh_official_x_feed import merge_references


class OfficialXFeedTests(unittest.TestCase):
    def test_keeps_only_allowlisted_ids_and_merges_prior_deployment(self):
        config = {'version': 1, 'accounts': {'Market': 'chiikawa'},
                  'posts': {'Market': ['2131000000000000000']}}
        payload = {
            'includes': {'users': [{'id': '1', 'username': 'market'}, {'id': '2', 'username': 'else'}]},
            'data': [
                {'id': '2132000000000000000', 'author_id': '1', 'text': 'not published'},
                {'id': '2133000000000000000', 'author_id': '2'},
                {'id': 'invalid', 'author_id': '1'},
            ],
        }
        previous = {'posts': {'MARKET': ['2130000000000000000', '2132000000000000000'],
                              'else': ['2134000000000000000']}}
        result = merge_references(config, payload, previous)
        self.assertEqual(result, dict(config, posts={'Market': [
            '2132000000000000000', '2131000000000000000', '2130000000000000000',
        ]}))


if __name__ == '__main__':
    unittest.main()
