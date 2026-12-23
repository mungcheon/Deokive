import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../models/folder_item.dart';
import '../models/goods_catalog_entry.dart';
import '../models/goods_item.dart';
import '../state/app_state.dart';
import '../widgets/goods_name_search_field.dart';
import 'catalog_asset_urls.dart';

Future<bool> showCatalogGoodsImportFlow(
  BuildContext context, {
  FolderItem? initialFolder,
}) async {
  final appState = context.read<AppState>();

  final entry = await showGoodsCatalogPicker(
    context,
    catalog: appState.curatedCatalogEntries,
    ownedCountBuilder: (entry) => _ownedCountForCatalogEntry(appState, entry),
    actionLabel: '추가하기',
  );
  if (entry == null || !context.mounted) return false;

  return showCatalogGoodsImportFlowForEntry(
    context,
    entry: entry,
    initialFolder: initialFolder,
  );
}

Future<bool> showCatalogGoodsImportFlowForEntry(
  BuildContext context, {
  required GoodsCatalogEntry entry,
  FolderItem? initialFolder,
}) =>
    showCatalogGoodsImportFlowForEntries(
      context,
      entries: [entry],
      initialFolder: initialFolder,
    );

Future<bool> showCatalogGoodsImportFlowForEntries(
  BuildContext context, {
  required List<GoodsCatalogEntry> entries,
  FolderItem? initialFolder,
}) async {
  if (entries.isEmpty) return false;
  final appState = context.read<AppState>();
  final locale = Localizations.localeOf(context).toLanguageTag();

  final shouldContinue =
      await _confirmDuplicateImport(context, appState, entries);
  if (!shouldContinue || !context.mounted) return false;

  final destination = await _pickDestinationForCatalogImport(
    context,
    appState,
    initialFolder: initialFolder,
    entryCount: entries.length,
  );
  if (destination == null || !context.mounted) return false;

  try {
    final items = [
      for (final entry in entries)
        goodsItemFromCatalogEntry(
          appState: appState,
          entry: entry,
          folder: destination.folder,
          locale: locale,
          addToWishlist: destination.addToWishlist,
          wishlistTargetFolder: destination.wishlistTargetFolder,
        ),
    ];
    appState.addGoodsBatch(items);
  } catch (error) {
    if (!context.mounted) return false;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('DB 추가에 실패했어요. $error')),
    );
    return false;
  }

  final addedLabel = entries.length == 1
      ? "'${entries.single.displayName(locale: locale)}'을(를)"
      : '굿즈 ${entries.length}개를';
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        destination.addToWishlist
            ? '$addedLabel 위시리스트에 추가했어요.'
            : '$addedLabel ${destination.folder.name}에 추가했어요.',
      ),
      action: SnackBarAction(
        label: '폴더 보기',
        onPressed: () {
          Navigator.of(context).popUntil((route) => route.isFirst);
          appState.setTab(2);
        },
      ),
    ),
  );
  return true;
}

Future<bool> _confirmDuplicateImport(
  BuildContext context,
  AppState appState,
  List<GoodsCatalogEntry> entries,
) async {
  final folderNameById = {
    for (final folder in appState.folders) folder.id: folder.name,
  };
  final duplicates = <String>[];
  for (final entry in entries) {
    final matches = matchingCatalogGoodsItems(
      goodsItems: appState.goodsItems,
      entry: entry,
    );
    if (matches.isEmpty) continue;
    final folderNames = matches
        .map((item) => folderNameById[item.folderId] ?? '알 수 없는 폴더')
        .toSet()
        .join(', ');
    duplicates.add(
        '"${entry.displayName(locale: Localizations.localeOf(context).toLanguageTag())}" ($folderNames)');
  }
  if (duplicates.isEmpty) return true;
  final duplicatePreview = duplicates.take(5).join('\n');
  final remaining = duplicates.length - 5;

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('이미 보유 중인 굿즈예요'),
        scrollable: true,
        content: Text(entries.length == 1
            ? '${duplicates.single}에 이미 있어요.\n그래도 하나 더 추가할까요?'
            : '선택한 굿즈 중 ${duplicates.length}개를 이미 보유하고 있어요.\n\n'
                '$duplicatePreview${remaining > 0 ? '\n외 $remaining개' : ''}\n\n'
                '선택한 굿즈 ${entries.length}개를 모두 추가할까요?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('추가'),
          ),
        ],
      );
    },
  );
  return confirmed ?? false;
}

Future<_CatalogImportDestination?> _pickDestinationForCatalogImport(
  BuildContext context,
  AppState appState, {
  FolderItem? initialFolder,
  int entryCount = 1,
}) async {
  final folders = _sortedImportTargetFolders(appState, initialFolder);
  if (folders.isEmpty) {
    appState.ensureDefaultFoldersForImport();
  }
  final refreshedFolders = _sortedImportTargetFolders(appState, initialFolder);
  final wishlistFolder = _wishlistFolder(appState);
  if (refreshedFolders.isEmpty && wishlistFolder == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('먼저 굿즈를 넣을 폴더를 만들어 주세요.')),
    );
    return null;
  }

  var selectedKind = refreshedFolders.isNotEmpty
      ? _CatalogImportKind.owned
      : _CatalogImportKind.wishlist;
  String? selectedId = initialFolder != null &&
          refreshedFolders.any((folder) => folder.id == initialFolder.id)
      ? initialFolder.id
      : refreshedFolders.isNotEmpty
          ? refreshedFolders.first.id
          : null;

  return showModalBottomSheet<_CatalogImportDestination>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.92,
        minChildSize: 0.82,
        maxChildSize: 0.98,
        builder: (context, scrollController) {
          return StatefulBuilder(
            builder: (context, setSheetState) {
              final selectedFolder = selectedId == null
                  ? null
                  : refreshedFolders.firstWhere(
                      (folder) => folder.id == selectedId,
                      orElse: () => refreshedFolders.first,
                    );
              final destinationFolder =
                  selectedKind == _CatalogImportKind.wishlist
                      ? wishlistFolder
                      : selectedFolder;
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entryCount == 1
                            ? 'DB 굿즈 추가 위치'
                            : '굿즈 $entryCount개 추가 위치',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '가지고 있는 굿즈는 폴더에, 사고 싶은 굿즈는 위시리스트에 담을 수 있어요.',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.58),
                            ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          if (refreshedFolders.isNotEmpty)
                            Expanded(
                              child: _CatalogImportDestinationTile(
                                icon: Icons.inventory_2_rounded,
                                iconColor:
                                    Theme.of(context).colorScheme.primary,
                                title: '내 굿즈함',
                                subtitle: selectedFolder == null
                                    ? '폴더 선택 필요'
                                    : '${selectedFolder.name} 저장',
                                selected:
                                    selectedKind == _CatalogImportKind.owned,
                                compact: true,
                                onTap: () {
                                  setSheetState(() {
                                    selectedKind = _CatalogImportKind.owned;
                                  });
                                },
                              ),
                            ),
                          if (refreshedFolders.isNotEmpty &&
                              wishlistFolder != null)
                            const SizedBox(width: 8),
                          if (wishlistFolder != null)
                            Expanded(
                              child: _CatalogImportDestinationTile(
                                icon: Icons.favorite_border_rounded,
                                iconColor: wishlistFolder.color,
                                title: '위시리스트',
                                subtitle: '0원 · 위시',
                                selected:
                                    selectedKind == _CatalogImportKind.wishlist,
                                compact: true,
                                onTap: () {
                                  setSheetState(() {
                                    selectedKind = _CatalogImportKind.wishlist;
                                  });
                                },
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '저장할 폴더',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Expanded(
                        child: ListView.builder(
                          controller: scrollController,
                          itemCount: refreshedFolders.length,
                          itemBuilder: (context, index) {
                            final folder = refreshedFolders[index];
                            final folderType = folder.isGroup ? '그룹' : '폴더';
                            final selected =
                                selectedKind == _CatalogImportKind.owned &&
                                    folder.id == selectedId;
                            final defaultLabel =
                                index == 0 ? '기본 저장 위치' : folderType;
                            return Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              elevation: 0,
                              color: selected
                                  ? Theme.of(context)
                                      .colorScheme
                                      .primary
                                      .withValues(alpha: 0.08)
                                  : Theme.of(context)
                                      .colorScheme
                                      .surfaceContainerHighest
                                      .withValues(alpha: 0.38),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                                side: BorderSide(
                                  color: selected
                                      ? Theme.of(context)
                                          .colorScheme
                                          .primary
                                          .withValues(alpha: 0.36)
                                      : Colors.transparent,
                                ),
                              ),
                              child: ListTile(
                                onTap: () {
                                  setSheetState(() {
                                    selectedKind = _CatalogImportKind.owned;
                                    selectedId = folder.id;
                                  });
                                },
                                leading: Icon(folder.icon, color: folder.color),
                                title: Text(
                                  folder.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                subtitle: Text(
                                  '$defaultLabel · 보유 ${appState.goodsCountForFolder(folder.id)}개',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                trailing: Icon(
                                  selected
                                      ? Icons.check_circle_rounded
                                      : Icons.circle_outlined,
                                  color: selected
                                      ? Theme.of(context).colorScheme.primary
                                      : Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withValues(alpha: 0.32),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                      Builder(
                        builder: (context) {
                          final canImport = destinationFolder != null;
                          final label =
                              selectedKind == _CatalogImportKind.wishlist
                                  ? '위시리스트에 추가'
                                  : '선택한 폴더에 추가';
                          return _CatalogImportActionButton(
                            key: const Key(
                              'catalog-import-destination-add-button',
                            ),
                            label: entryCount == 1
                                ? label
                                : '$label ($entryCount개)',
                            icon: Icons.add_rounded,
                            onPressed: canImport
                                ? () => Navigator.pop(
                                      sheetContext,
                                      _CatalogImportDestination(
                                        folder: destinationFolder,
                                        addToWishlist: selectedKind ==
                                            _CatalogImportKind.wishlist,
                                        wishlistTargetFolder: selectedFolder,
                                      ),
                                    )
                                : null,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      );
    },
  );
}

enum _CatalogImportKind {
  wishlist,
  owned,
}

class _CatalogImportActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  const _CatalogImportActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final enabled = onPressed != null;
    final backgroundColor = enabled
        ? colorScheme.primary.withValues(alpha: 0.12)
        : colorScheme.surfaceContainerHighest;
    final foregroundColor = enabled
        ? colorScheme.primary
        : colorScheme.onSurfaceVariant.withValues(alpha: 0.72);
    return SizedBox(
      width: double.infinity,
      height: 42,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 16),
        label: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.visible,
            softWrap: false,
            style: TextStyle(
              color: foregroundColor,
              fontSize: 13,
              fontWeight: FontWeight.w800,
              height: 1,
              letterSpacing: 0,
              fontFamilyFallback: const [
                'Malgun Gothic',
                'Apple SD Gothic Neo',
              ],
              shadows: const [],
            ),
          ),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          disabledBackgroundColor: colorScheme.surfaceContainerHighest,
          disabledForegroundColor:
              colorScheme.onSurfaceVariant.withValues(alpha: 0.72),
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: const StadiumBorder(),
          side: BorderSide(
            color: enabled
                ? colorScheme.primary.withValues(alpha: 0.22)
                : colorScheme.outlineVariant,
          ),
          textStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            height: 1,
            letterSpacing: 0,
            fontFamilyFallback: [
              'Malgun Gothic',
              'Apple SD Gothic Neo',
            ],
            shadows: [],
          ),
        ).copyWith(
          overlayColor: WidgetStatePropertyAll(
            colorScheme.primary.withValues(alpha: enabled ? 0.10 : 0),
          ),
        ),
      ),
    );
  }
}

class _CatalogImportDestination {
  final FolderItem folder;
  final bool addToWishlist;
  final FolderItem? wishlistTargetFolder;

  const _CatalogImportDestination({
    required this.folder,
    required this.addToWishlist,
    this.wishlistTargetFolder,
  });
}

FolderItem? _wishlistFolder(AppState appState) {
  for (final folder in appState.folders) {
    if (folder.isSystemWishlist || folder.id == kSystemWishlistFolderId) {
      return folder;
    }
  }
  return null;
}

class _CatalogImportDestinationTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  const _CatalogImportDestinationTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = selected ? theme.colorScheme.primary : iconColor;
    return Material(
      color: selected
          ? theme.colorScheme.primary.withValues(alpha: 0.08)
          : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.44),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(compact ? 10 : 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected
                  ? theme.colorScheme.primary.withValues(alpha: 0.45)
                  : theme.colorScheme.outline.withValues(alpha: 0.22),
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: compact ? 18 : 20,
                backgroundColor: color.withValues(alpha: 0.14),
                child: Icon(icon, color: color, size: compact ? 19 : 21),
              ),
              SizedBox(width: compact ? 9 : 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: compact ? 1 : 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.62),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                color: selected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurface.withValues(alpha: 0.28),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

GoodsItem goodsItemFromCatalogEntry({
  required AppState appState,
  required GoodsCatalogEntry entry,
  required FolderItem folder,
  String locale = 'ko',
  bool addToWishlist = false,
  FolderItem? wishlistTargetFolder,
  Uint8List? imageBytes,
}) {
  final officialPrice = entry.officialPriceJpy ?? entry.officialPriceKrw;
  final officialCurrency =
      entry.officialPriceJpy != null ? Currency.jpy : Currency.krw;
  final paidCurrency =
      officialPrice == null ? appState.displayCurrency : officialCurrency;
  final category = entry.normalizedCategory.trim().isEmpty
      ? '기타'
      : entry.normalizedCategory.trim();

  return GoodsItem(
    id: const Uuid().v4(),
    folderId: folder.id,
    name: entry.displayName(locale: locale),
    category: category,
    kind: entry.subSeries?.trim().isEmpty ?? true
        ? null
        : entry.subSeries!.trim(),
    quantity: 1,
    officialPrice: officialPrice,
    paidPrice: addToWishlist ? 0 : officialPrice,
    priceCurrencyCode: paidCurrency.code,
    officialPriceCurrencyCode: officialCurrency.code,
    purchaseDate: null,
    isPreorder: false,
    itemCondition: addToWishlist ? ItemCondition.wish : ItemCondition.unopened,
    seriesName: entry.seriesName?.trim() ?? '',
    characterName: entry.characterName.trim(),
    affiliation:
        entry.affiliation.trim().isEmpty ? null : entry.affiliation.trim(),
    companyName:
        entry.sourceStore.trim().isEmpty ? null : entry.sourceStore.trim(),
    purchasePlace: null,
    releaseDate: _parseCatalogReleaseDate(entry.releaseDate),
    memo: entry.sourceUrl?.trim().isEmpty ?? true
        ? 'DB에서 추가'
        : 'DB에서 추가\n출처: ${entry.sourceUrl!.trim()}',
    plannedShippingDate: null,
    status: addToWishlist ? '위시' : '미개봉',
    purchaseState: addToWishlist ? PurchaseState.wished : PurchaseState.owned,
    wishlistTargetFolderId: addToWishlist ? wishlistTargetFolder?.id : null,
    barcode:
        entry.barcode?.trim().isEmpty ?? true ? null : entry.barcode!.trim(),
    storageLocation: null,
    imageBytesList: imageBytes == null ? const [] : [imageBytes],
    imageUrl: catalogEntryImageReference(entry),
    isFavorite: false,
  );
}

List<FolderItem> _sortedImportTargetFolders(
  AppState appState,
  FolderItem? initialFolder,
) {
  return sortedCatalogImportTargetFolders(
    folders: appState.owningFolders,
    initialFolder: initialFolder,
  );
}

List<FolderItem> sortedCatalogImportTargetFolders({
  required Iterable<FolderItem> folders,
  FolderItem? initialFolder,
}) {
  final source = folders.where((folder) => !folder.isSystemWishlist).toList();
  if (source.isEmpty) return const [];

  final originalIndexById = <String, int>{};
  for (var index = 0; index < source.length; index++) {
    originalIndexById[source[index].id] = index;
  }

  return [...source]..sort((a, b) {
      if (initialFolder != null) {
        if (a.id == initialFolder.id && b.id != initialFolder.id) return -1;
        if (b.id == initialFolder.id && a.id != initialFolder.id) return 1;
      }

      final aTopLevel = a.parentId == null ? 0 : 1;
      final bTopLevel = b.parentId == null ? 0 : 1;
      if (aTopLevel != bTopLevel) {
        return aTopLevel.compareTo(bTopLevel);
      }

      final aGroup = a.isGroup ? 1 : 0;
      final bGroup = b.isGroup ? 1 : 0;
      if (aGroup != bGroup) return aGroup.compareTo(bGroup);

      return (originalIndexById[a.id] ?? 0)
          .compareTo(originalIndexById[b.id] ?? 0);
    });
}

List<GoodsItem> matchingCatalogGoodsItems({
  required Iterable<GoodsItem> goodsItems,
  required GoodsCatalogEntry entry,
}) {
  final catalogNames = entry.searchNames;
  final catalogBarcode = entry.barcode?.trim() ?? '';
  return goodsItems.where((item) {
    final name = item.name.trim();
    final sameName = name.isNotEmpty &&
        (name == entry.nameKo.trim() ||
            (catalogNames.contains(name) &&
                ((entry.seriesName ?? '').isEmpty ||
                    item.seriesName.isEmpty ||
                    item.seriesName == entry.seriesName)));
    final sameBarcode = catalogBarcode.isNotEmpty &&
        (item.barcode?.trim() ?? '') == catalogBarcode;
    return sameName || sameBarcode;
  }).toList(growable: false);
}

int _ownedCountForCatalogEntry(AppState appState, GoodsCatalogEntry entry) {
  return matchingCatalogGoodsItems(
    goodsItems: appState.goodsItems,
    entry: entry,
  ).fold(0, (sum, item) => sum + item.quantity);
}

DateTime? _parseCatalogReleaseDate(String? raw) {
  final value = raw?.trim();
  if (value == null || value.isEmpty) return null;
  return DateTime.tryParse(value) ??
      DateTime.tryParse('$value-01') ??
      DateTime.tryParse('$value-01-01');
}

Future<Uint8List?> loadCatalogEntryImageBytes(
  GoodsCatalogEntry entry, {
  bool includeRemote = true,
}) async {
  if (!entry.hasMainImage) return null;
  final localBytes = await loadCatalogEntryBundledImageBytes(entry);
  if (localBytes != null) return localBytes;

  if (!includeRemote) return null;

  var url = entry.imageUrl?.trim() ?? '';
  if (url.isEmpty) return null;
  url = url.replaceAll('&amp;', '&');
  if (url.startsWith('//')) url = 'https:$url';
  if (!url.startsWith('http')) return null;

  try {
    final response = await http.get(
      Uri.parse(url),
      headers: const {
        'User-Agent': 'Mozilla/5.0 Deokive/1.0',
        'Accept': 'image/*,*/*',
      },
    ).timeout(const Duration(seconds: 8));
    if (response.statusCode != 200 || response.bodyBytes.isEmpty) {
      return null;
    }
    return response.bodyBytes;
  } catch (_) {
    return null;
  }
}

@visibleForTesting
Future<Uint8List?> loadCatalogEntryBundledImageBytes(
  GoodsCatalogEntry entry,
) async {
  final localPath = entry.localImagePath?.trim() ?? '';
  if (localPath.isNotEmpty) {
    for (final assetKey in _candidateAssetKeys(localPath)) {
      try {
        final data = await rootBundle.load(assetKey);
        return data.buffer.asUint8List();
      } catch (_) {
        // Try the next common Flutter web/native asset key shape.
      }
    }
    if (kIsWeb) {
      final bytes = await _loadWebAssetBytes(localPath);
      if (bytes != null) return bytes;
    }
    // Fall back to the remote URL when a bundled cache file is unavailable.
  }
  return null;
}

Future<Uint8List?> _loadWebAssetBytes(String assetPath) async {
  for (final url in publicCatalogAssetUrls(assetPath)) {
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: const {
          'User-Agent': 'Mozilla/5.0 Deokive/1.0',
          'Accept': 'image/*,*/*',
        },
      ).timeout(const Duration(seconds: 8));
      if (response.statusCode == 200 && response.bodyBytes.isNotEmpty) {
        return response.bodyBytes;
      }
    } catch (_) {
      // Try the next public asset URL shape.
    }
  }
  return null;
}

List<String> _candidateAssetKeys(String assetPath) {
  final keys = <String>[assetPath];
  if (assetPath.startsWith('assets/')) {
    keys.add('assets/$assetPath');
  }
  return keys.toSet().toList(growable: false);
}

String? catalogEntryImageReference(
  GoodsCatalogEntry entry, {
  bool preferLocalAsset = true,
}) {
  if (!entry.hasMainImage) return null;
  final localPath = entry.localImagePath?.trim() ?? '';
  final remoteUrl = entry.imageUrl?.trim() ?? '';
  final normalizedRemoteUrl = remoteUrl.isEmpty
      ? null
      : remoteUrl.replaceAll('&amp;', '&').replaceFirst(
            RegExp(r'^//'),
            'https://',
          );

  if (preferLocalAsset && localPath.isNotEmpty) return localPath;
  return normalizedRemoteUrl ?? (localPath.isNotEmpty ? localPath : null);
}
