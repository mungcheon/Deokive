from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

try:
    sys.stdout.reconfigure(encoding="utf-8")
except Exception:
    pass

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_INPUT = ROOT / "server" / "catalog_seed_from_local.json"
DEFAULT_OUTPUT = ROOT / "lib" / "data" / "catalog" / "seed_catalog.dart"
DEFAULT_REFERENCE_META = ROOT / "data" / "catalog_public_meta.json"

FIELD_MAP = [
    ("id", "catalog_index", "int"),
    ("nameKo", "name_ko", "string_required"),
    ("nameJa", "name_ja", "string"),
    ("nameEn", "name_en", "string"),
    ("nameZh", "name_zh", "string"),
    ("nameZhHant", "name_zh_hant", "string"),
    ("nameAliases", "name_aliases", "strings"),
    ("machineTranslatedNames", "machine_translated_names", "strings"),
    ("category", "category", "string_required"),
    ("characterName", "character_name", "string_required"),
    ("affiliation", "affiliation", "string"),
    ("seriesName", "series_name", "string"),
    ("subSeries", "sub_series", "string"),
    ("officialPriceJpy", "official_price_jpy", "int"),
    ("officialPriceKrw", "official_price_krw", "int"),
    ("barcode", "barcode", "string"),
    ("imageUrl", "image_url", "string"),
    ("localImagePath", "local_image_path", "string"),
    ("imageRole", "image_role", "string"),
    ("catalogRole", "catalog_role", "string"),
    ("variantGroupKey", "variant_group_key", "string"),
    ("variantIndex", "variant_index", "int"),
    ("variantCount", "variant_count", "int"),
    ("collectionBarcode", "collection_barcode", "string"),
    ("sourceUrl", "source_url", "string"),
    ("sourceStore", "source_store", "string"),
    ("releaseDate", "release_date", "string"),
]


def _dart_string(value: object) -> str:
    text = str(value)
    text = text.replace("\\", "\\\\").replace("$", r"\$")
    if "'" not in text and "\n" not in text and "\r" not in text:
        return f"'{text}'"
    escaped = text.replace("'", "\\'").replace("\r", "\\r").replace("\n", "\\n")
    return f"'{escaped}'"


def _int_value(value: object | None) -> int | None:
    if value in (None, ""):
        return None
    try:
        return int(value)
    except (TypeError, ValueError):
        return None


def _entry_lines(row: dict[str, Any]) -> list[str]:
    lines = ["  GoodsCatalogEntry("]
    for dart_name, json_name, kind in FIELD_MAP:
        value = row.get(json_name)
        if kind == "strings":
            if isinstance(value, list) and value:
                aliases = ", ".join(_dart_string(alias) for alias in value if isinstance(alias, str) and alias)
                if aliases:
                    lines.append(f"    {dart_name}: [{aliases}],")
            continue
        if kind == "int":
            number = _int_value(value)
            if number is not None:
                lines.append(f"    {dart_name}: {number},")
            continue
        if value in (None, ""):
            if kind == "string_required":
                value = ""
            else:
                continue
        lines.append(f"    {dart_name}: {_dart_string(value)},")
    lines.append("  ),")
    return lines


def generate(
    rows: list[dict[str, Any]],
    *,
    source_label: str = "server/catalog_seed_from_local.json",
) -> str:
    lines = [
        "import '../../models/goods_catalog_entry.dart';",
        "",
        f"/// Auto-generated from {source_label}.",
        "/// Do not edit by hand; run tools/generate_seed_catalog_dart.py.",
        "const List<GoodsCatalogEntry> kSeedCatalog = [",
    ]
    for row in rows:
        if isinstance(row, dict):
            lines.extend(_entry_lines(row))
    lines.append("];")
    lines.append("")
    return "\n".join(lines)


def reference_row_count(path: Path) -> int | None:
    if not path.exists():
        return None
    data = json.loads(path.read_text(encoding="utf-8-sig"))
    if isinstance(data, dict):
        for key in ("row_count", "total_items"):
            value = data.get(key)
            if value is None:
                continue
            try:
                return int(value)
            except (TypeError, ValueError):
                continue
    return None


def validate_row_count(
    rows: list[dict[str, Any]],
    *,
    reference_meta: Path,
    allow_row_count_drop: bool = False,
) -> None:
    if allow_row_count_drop:
        return
    expected = reference_row_count(reference_meta)
    if expected is None:
        return
    actual = len(rows)
    if actual < expected:
        raise SystemExit(
            "refusing to generate a smaller seed catalog: "
            f"input rows={actual}, reference rows={expected}, "
            f"reference={reference_meta}. "
            "Pass --allow-row-count-drop only for an intentional dedupe/prune."
        )


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--input", type=Path, default=DEFAULT_INPUT)
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT)
    parser.add_argument("--reference-meta", type=Path, default=DEFAULT_REFERENCE_META)
    parser.add_argument("--allow-row-count-drop", action="store_true")
    args = parser.parse_args()

    payload = json.loads(args.input.read_text(encoding="utf-8-sig"))
    rows = payload.get("items") if isinstance(payload, dict) else payload
    if not isinstance(rows, list):
        raise SystemExit(f"{args.input} must contain a JSON list or catalog object with items")
    rows = [row for row in rows if isinstance(row, dict)]
    validate_row_count(
        rows,
        reference_meta=args.reference_meta,
        allow_row_count_drop=args.allow_row_count_drop,
    )
    args.output.parent.mkdir(parents=True, exist_ok=True)
    input_path = args.input.resolve()
    try:
        source_label = input_path.relative_to(ROOT).as_posix()
    except ValueError:
        source_label = input_path.as_posix()
    args.output.write_text(generate(rows, source_label=source_label), encoding="utf-8")
    print(json.dumps({"rows": len(rows), "output": str(args.output)}, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
