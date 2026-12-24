from __future__ import annotations

import tempfile
import unittest
from io import BytesIO
from pathlib import Path
from unittest.mock import patch

from PIL import Image

from tools.cache_catalog_images import _cache_name, _optimize_image_bytes, cache_images


class CacheCatalogImagesTest(unittest.TestCase):
    def test_product_sheet_regions_keep_separate_cache_entries(self) -> None:
        source = "https://example.com/lineup.png#xywh=pixel:"
        left = _cache_name(source + "0,0,20,20")
        right = _cache_name(source + "20,0,20,20")
        self.assertNotEqual(left, right)
        sheet = Image.new("RGB", (40, 20), "black")
        sheet.paste("white", (20, 0, 40, 20))
        stream = BytesIO()
        sheet.save(stream, format="PNG")
        with tempfile.TemporaryDirectory() as directory:
            target = Path(directory) / right
            result = _optimize_image_bytes(stream.getvalue(), target, 12, 90, fragment="xywh=pixel:20,0,20,20")
            self.assertEqual(result, (True, None))
            with Image.open(target) as image:
                self.assertEqual(image.size, (12, 12))
                self.assertGreater(min(image.getpixel((0, 0))[:3]), 245)
            for invalid in ("xywh=pixel:0,0,0,10", "xywh=pixel:0,0,41,20", "xywh=pixel:-1,0,10,20"):
                other = Path(directory) / left
                ok, _ = _optimize_image_bytes(stream.getvalue(), other, 12, 90, fragment=invalid)
                self.assertFalse(ok)
                self.assertFalse(other.exists())

    def test_row_indexes_limit_cache_assignment(self) -> None:
        with tempfile.TemporaryDirectory() as raw_tmp:
            cache_dir = Path(raw_tmp)
            rows = [
                {"catalog_index": 1, "image_url": "https://example.com/a.jpg"},
                {"catalog_index": 2, "image_url": "https://example.com/b.jpg"},
            ]

            def fake_download(url: str, target: Path, max_size: int, quality: int) -> tuple[bool, str | None]:
                target.write_bytes(b"image")
                return True, None

            with patch("tools.cache_catalog_images._download_image", side_effect=fake_download):
                result = cache_images(
                    rows,
                    cache_dir,
                    max_rows=None,
                    dry_run=False,
                    delay_seconds=0,
                    max_size=640,
                    quality=78,
                    row_indexes={2},
                )

            self.assertEqual(result["checked_with_image_url"], 1)
            self.assertNotIn("local_image_path", rows[0])
            self.assertTrue(rows[1]["local_image_path"].startswith("assets/catalog_images/"))


if __name__ == "__main__":
    unittest.main()
