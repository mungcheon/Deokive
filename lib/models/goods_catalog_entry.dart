/// Read-only editor-curated catalog entry. Mirrors the server `goods_catalog`
/// table fields but is also bundled statically in
/// `lib/data/chiikawa_seed_catalog.dart` so autocomplete works before the
/// app talks to the server.
class GoodsCatalogEntry {
  final int? id;
  final String nameKo;
  final String? nameJa;
  final String? nameEn;
  final String? nameZh;
  final String? nameZhHant;
  final List<String> nameAliases;
  final List<String> machineTranslatedNames;
  final String category;
  final String characterName;
  final String affiliation;
  final String? seriesName;
  final String? subSeries;
  final int? officialPriceJpy;
  final int? officialPriceKrw;
  final String? barcode;
  final String? imageUrl;
  final String? localImagePath;
  final String? imageRole;
  final String? catalogRole;
  final String? variantGroupKey;
  final int? variantIndex;
  final int? variantCount;
  final String? collectionBarcode;
  final String? sourceUrl;
  final String sourceStore;
  final String? releaseDate;

  const GoodsCatalogEntry({
    this.id,
    required this.nameKo,
    this.nameJa,
    this.nameEn,
    this.nameZh,
    this.nameZhHant,
    this.nameAliases = const [],
    this.machineTranslatedNames = const [],
    required this.category,
    required this.characterName,
    this.affiliation = '',
    this.seriesName,
    this.subSeries,
    this.officialPriceJpy,
    this.officialPriceKrw,
    this.barcode,
    this.imageUrl,
    this.localImagePath,
    this.imageRole,
    this.catalogRole,
    this.variantGroupKey,
    this.variantIndex,
    this.variantCount,
    this.collectionBarcode,
    this.sourceUrl,
    this.sourceStore = '',
    this.releaseDate,
  });

  factory GoodsCatalogEntry.fromJson(Map<String, dynamic> json) {
    return GoodsCatalogEntry(
      id: (json['id'] ?? json['catalog_index']) as int?,
      nameKo: json['name_ko'] as String? ?? '',
      nameJa: json['name_ja'] as String?,
      nameEn: json['name_en'] as String?,
      nameZh: json['name_zh'] as String?,
      nameZhHant: json['name_zh_hant'] as String?,
      nameAliases:
          (json['name_aliases'] as List?)?.whereType<String>().toList() ??
              const [],
      machineTranslatedNames: (json['machine_translated_names'] as List?)
              ?.whereType<String>()
              .toList() ??
          const [],
      category: json['category'] as String? ?? '',
      characterName: json['character_name'] as String? ?? '',
      affiliation: json['affiliation'] as String? ?? '',
      seriesName: json['series_name'] as String?,
      subSeries: json['sub_series'] as String?,
      officialPriceJpy: json['official_price_jpy'] as int?,
      officialPriceKrw: json['official_price_krw'] as int?,
      barcode: json['barcode'] as String?,
      imageUrl: json['image_url'] as String?,
      localImagePath: json['local_image_path'] as String?,
      imageRole: json['image_role'] as String?,
      catalogRole: json['catalog_role'] as String?,
      variantGroupKey: json['variant_group_key'] as String?,
      variantIndex: json['variant_index'] as int?,
      variantCount: json['variant_count'] as int?,
      collectionBarcode: json['collection_barcode'] as String?,
      sourceUrl: json['source_url'] as String?,
      sourceStore: json['source_store'] as String? ?? '',
      releaseDate: json['release_date'] as String?,
    );
  }

  /// Every stored language name identifies the same product.
  Set<String> get localizedNames => {
        for (final value in [nameKo, nameEn, nameJa, nameZh, nameZhHant])
          if (value != null && value.trim().isNotEmpty) value.trim(),
      };

  Map<String, String> get namesByLocale => {
        for (final (locale, name) in [
          ('ko', nameKo),
          ('en', nameEn),
          ('ja', nameJa),
          ('zh', nameZh),
          ('zh-Hant', nameZhHant),
        ])
          if (name != null && name.trim().isNotEmpty) locale: name.trim(),
      };

  Set<String> get searchNames => {
        ...localizedNames,
        for (final name in nameAliases)
          if (name.trim().isNotEmpty) name.trim(),
      };

  String displayName({String locale = 'ko'}) {
    final preferred = switch (_localeKey(locale)) {
      'en' => nameEn,
      'ja' => nameJa,
      'zh' => nameZh,
      'zh-Hant' => nameZhHant ?? nameZh,
      _ => nameKo,
    };
    if (preferred != null && preferred.trim().isNotEmpty) {
      return preferred.trim();
    }
    return localizedNames.firstOrNull ?? '';
  }

  static String? nameForLocale(Map<String, String> names, String locale) {
    final key = _localeKey(locale);
    return names[key] ?? (key == 'zh-Hant' ? names['zh'] : null);
  }

  static String _localeKey(String locale) {
    final language = locale.replaceAll('_', '-').toLowerCase();
    return switch (language.split('-').first) {
      'ja' => 'ja',
      'en' => 'en',
      'zh' => language.contains('hant') ||
              language.endsWith('-tw') ||
              language.endsWith('-hk')
          ? 'zh-Hant'
          : 'zh',
      _ => 'ko',
    };
  }

  String get normalizedCategory {
    final compact = category.replaceAll(RegExp(r'\s+'), '');
    return _categoryAliases[compact] ?? category;
  }

  bool get hasMainImage =>
      imageRole != 'reference' &&
      imageRole != 'unverified' &&
      ((localImagePath?.trim().isNotEmpty ?? false) ||
          (imageUrl?.trim().isNotEmpty ?? false));
  bool get isReferenceImage => imageRole == 'reference';
  bool get isCollectionParent => catalogRole == 'collection_parent';

  bool isMachineTranslated(String locale) {
    final normalized = locale.replaceAll('_', '-').toLowerCase();
    final language = normalized.split('-').first;
    return machineTranslatedNames.contains('name_$language');
  }

  String? get originalName {
    if (!isMachineTranslated('ja') && (nameJa?.trim().isNotEmpty ?? false))
      return nameJa;
    if (!isMachineTranslated('ko') && nameKo.trim().isNotEmpty) return nameKo;
    return nameAliases.isEmpty ? null : nameAliases.first;
  }

  String? get displayImagePath {
    if (imageRole == 'unverified') return null;
    final local = localImagePath?.trim() ?? '';
    if (local.isNotEmpty) return local;
    final remote = imageUrl?.trim() ?? '';
    return remote.isEmpty ? null : remote;
  }
}

const Map<String, String> _categoryAliases = {
  '봉제인형': '인형',
  '러버마스코트': '마스코트',
  '미니피규어': '피규어',
  '넨도로이드': '피규어',
  '아크릴스탠드': '아크릴 스탠드',
  '러버스트랩': '키링',
  '일러스트카드': '카드',
  '토트백': '가방',
  '백팩': '가방',
  '숄더백': '가방',
  '머그': '머그컵',
  '필기구': '문구',
  '筆記具': '문구',
  '文具': '문구',
  '靴下': '의류',
  '帽子': '의류',
  '양말': '의류',
  '모자': '의류',
  '아파렐': '의류',
  'アパレル': '의류',
  '머리띠': '액세서리',
  '포셰트': '가방',
  '쿠션': '생활잡화',
  '生活雑貨': '생활잡화',
  '雑貨': '생활잡화',
  '食器': '식기',
  '펜라이트': '응원봉',
  '우치와': '응원용품',
};
