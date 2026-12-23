import tempfile
import unittest
from pathlib import Path
from sys import path

path.insert(0, str(Path(__file__).resolve().parent))

from import_chiikawa_market_release import apply_sale_options, read_official_listings
from catalog_public_meta import duplicate_summary
from split_catalog_variants import design_base_name


class MarketReleaseTests(unittest.TestCase):
    def test_design_title_removes_box_quantity_but_keeps_the_gpsbox_brand(self):
        self.assertEqual(design_base_name('GPSBOX フィギュア（全6種） 1BOX 20パック入'),
                         'GPSBOX フィギュア（全6種）')

    def test_official_listing_pairs_locales_by_code_and_prefers_regular_sale(self):
        title = 'ちいかわ テスト商品【2026年12月25日発売】'
        item = {'name': title, 'date': '20261218',
                'url': 'https://chiikawamarket.jp/products/4571609381556'}
        listings = read_official_listings({
            'pre20261218:ja': {'4571609381556-01': dict(item, name='【予約】別商品')},
            '20261218:ja': {'4571609381556': item},
            '20261218:ko': {'4571609381556': {'name': '치이카와 테스트 상품'}},
            '20261218:en': {'4571609381556-01': {'name': 'Unmatched item'}},
        })
        confirmed = listings['4571609381556']
        self.assertEqual(confirmed['name'], 'ちいかわ テスト商品')
        self.assertEqual(confirmed['date'], '20261225')
        self.assertEqual(confirmed['names']['name_ko'], '치이카와 테스트 상품')
        self.assertEqual(confirmed['names']['name_en'], '')

    def test_sale_options_preserve_design_identity_and_separate_barcodes(self):
        code = '4571609381556'
        box_code = '4571609381563'
        group = f'https://chiikawamarket.jp/products/{code}'
        parent = {'catalog_index': 1, 'name_ko': '피규어', 'name_en': 'Figure',
                  'name_ja': 'フィギュア', 'name_zh': '手办', 'name_zh_hant': '手辦',
                  'source_url': group, 'source_store': '치이카와 마켓',
                  'catalog_role': 'collection_parent', 'variant_group_key': group,
                  'variant_count': 6, 'variant_index': 0, 'barcode': code}
        design = dict(parent, catalog_index=2, catalog_role='variant', variant_index=1, barcode=None)
        options = {code: [
            {'title': '単品', 'price': 132000, 'barcode': code, 'id': 101},
            {'title': 'BOX（6個入）', 'price': 792000, 'barcode': box_code, 'id': 102},
        ]}
        with tempfile.TemporaryDirectory() as directory:
            rows = [parent, design]
            extras, _ = apply_sale_options(rows, options, Path(directory))
            box, variant, single = rows + extras
            self.assertEqual((box['barcode'], box['official_price_jpy']), (box_code, 7920))
            self.assertEqual((single['barcode'], single['official_price_jpy']), (code, 1320))
            self.assertEqual((variant['barcode'], variant['collection_barcode']), (None, code))
            self.assertEqual(variant['catalog_index'], 2)
            self.assertEqual(duplicate_summary(rows + extras)['duplicate_groups'], 0)
            self.assertEqual(apply_sale_options(rows + extras, options, Path(directory)), ([], {}))


if __name__ == '__main__':
    unittest.main()
