import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../l10n/collection_labels.dart';
import 'package:provider/provider.dart';

import '../models/folder_item.dart';
import '../models/goods_catalog_entry.dart';
import '../state/app_state.dart';
import '../theme/deokive_palette.dart';
import '../utils/catalog_goods_importer.dart';
import '../widgets/catalog_entry_image.dart';
import '../widgets/deokive_header_title.dart';

class CatalogDatabaseScreen extends StatefulWidget {
  final FolderItem? initialFolder;

  const CatalogDatabaseScreen({
    super.key,
    this.initialFolder,
  });

  @override
  State<CatalogDatabaseScreen> createState() => _CatalogDatabaseScreenState();
}

class _CatalogDatabaseScreenState extends State<CatalogDatabaseScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _importingEntryKeys = {};
  final Map<String, GoodsCatalogEntry> _selectedEntries = {};
  bool _selecting = false;
  bool _batchImporting = false;
  String _query = '';
  final Set<String> _includedCategories = {};
  final Set<String> _excludedCategories = {};

  void _cycleCategory(String category) {
    setState(() {
      if (_includedCategories.remove(category)) {
        _excludedCategories.add(category);
      } else if (!_excludedCategories.remove(category)) {
        _includedCategories.add(category);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _addEntryFromList(
    BuildContext context,
    GoodsCatalogEntry entry,
  ) async {
    final key = _identityKey(entry);
    if (_importingEntryKeys.contains(key)) return;
    setState(() => _importingEntryKeys.add(key));
    try {
      final added = await showCatalogGoodsImportFlowForEntry(
        context,
        entry: entry,
        initialFolder: widget.initialFolder,
      );
      if (added && mounted) {
        setState(() {});
      }
    } finally {
      if (mounted) {
        setState(() => _importingEntryKeys.remove(key));
      }
    }
  }

  void _toggleSelection(GoodsCatalogEntry entry) {
    if (_batchImporting) return;
    final key = _identityKey(entry);
    setState(() {
      if (_selectedEntries.containsKey(key)) {
        _selectedEntries.remove(key);
      } else {
        _selectedEntries[key] = entry;
      }
    });
  }

  Future<void> _addSelectedEntries() async {
    if (_batchImporting || _selectedEntries.isEmpty) return;
    setState(() => _batchImporting = true);
    try {
      final added = await showCatalogGoodsImportFlowForEntries(
        context,
        entries: _selectedEntries.values.toList(),
        initialFolder: widget.initialFolder,
      );
      if (added && mounted) {
        setState(() {
          _selectedEntries.clear();
          _selecting = false;
        });
      }
    } finally {
      if (mounted) setState(() => _batchImporting = false);
    }
  }

  List<GoodsCatalogEntry> _displayEntries(AppState appState) {
    final uniqueEntries = <GoodsCatalogEntry>[];
    final seenKeys = <String>{};

    for (final entry in appState.curatedCatalogEntries) {
      if (entry.isCollectionParent || _isExampleEntry(entry)) continue;

      final key = _identityKey(entry);
      if (seenKeys.add(key)) {
        uniqueEntries.add(entry);
      }
    }

    return uniqueEntries;
  }

  List<GoodsCatalogEntry> _filteredEntries(
      List<GoodsCatalogEntry> source, String locale) {
    final normalizedQuery = _query.trim().toLowerCase();
    final entries = source.where((entry) {
      final category = entry.normalizedCategory.trim();
      if (_excludedCategories.contains(category) ||
          (_includedCategories.isNotEmpty &&
              !_includedCategories.contains(category))) {
        return false;
      }

      if (normalizedQuery.isEmpty) return true;
      final target = [
        ...entry.searchNames,
        entry.normalizedCategory,
        entry.characterName,
        entry.affiliation,
        entry.seriesName ?? '',
        entry.subSeries ?? '',
        entry.sourceStore,
        entry.barcode ?? '',
        entry.collectionBarcode ?? '',
      ].join(' ').toLowerCase();
      return target.contains(normalizedQuery);
    }).toList();

    entries.sort((a, b) {
      final bySeries = (a.seriesName ?? '').compareTo(b.seriesName ?? '');
      if (bySeries != 0) return bySeries;
      return a
          .displayName(locale: locale)
          .compareTo(b.displayName(locale: locale));
    });
    return entries;
  }

  List<String> _displayCategories(List<GoodsCatalogEntry> source) {
    final categories = <String>{};
    for (final entry in source) {
      final category = entry.normalizedCategory.trim();
      if (category.isNotEmpty) categories.add(category);
    }
    final sorted = categories.toList()..sort();
    return sorted;
  }

  static String _identityKey(GoodsCatalogEntry entry) {
    if (entry.variantGroupKey != null && entry.variantIndex != null) {
      return 'variant:${entry.variantGroupKey}:${entry.variantIndex}';
    }
    final barcode = entry.barcode?.trim() ?? '';
    if (barcode.isNotEmpty) return 'barcode:$barcode';

    final identityParts = [
      entry.affiliation,
      entry.seriesName ?? '',
      entry.nameKo,
      entry.nameJa ?? '',
      entry.category,
      entry.characterName,
      entry.subSeries ?? '',
    ].map((value) => value.trim().toLowerCase()).join('|');
    if (identityParts.replaceAll('|', '').isNotEmpty) {
      return 'identity:$identityParts';
    }

    final sourceUrl = entry.sourceUrl?.trim().toLowerCase() ?? '';
    if (sourceUrl.isNotEmpty) return 'source:$sourceUrl';

    return 'entry:${entry.id ?? entry.hashCode}';
  }

  static bool _isExampleEntry(GoodsCatalogEntry entry) {
    final values = [
      ...entry.localizedNames,
      entry.category,
      entry.characterName,
      entry.affiliation,
      entry.seriesName ?? '',
      entry.subSeries ?? '',
      entry.sourceStore,
      entry.sourceUrl ?? '',
      entry.displayImagePath ?? '',
    ].map((value) => value.trim().toLowerCase());

    return values.any(_looksLikeExampleText);
  }

  static bool _looksLikeExampleText(String value) {
    if (value.isEmpty) return false;

    return [
      'sample',
      'example',
      'placeholder',
      'image_placeholder',
      'no_image',
      'no-image',
      'noimage',
      'dummy',
      'test-image',
      'fixture',
      'blank',
      'default-image',
      'default_image',
      'coming-soon',
      'coming_soon',
      '예시',
      '샘플',
      '테스트',
      '더미',
    ].any(value.contains);
  }

  Future<void> _showAddSheet(
    BuildContext context,
    AppState appState,
    GoodsCatalogEntry entry,
  ) async {
    final parentContext = context;
    final ownedCount = matchingCatalogGoodsItems(
      goodsItems: appState.goodsItems,
      entry: entry,
    ).fold<int>(0, (sum, item) => sum + item.quantity);

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.80,
          minChildSize: 0.50,
          maxChildSize: 0.96,
          builder: (context, scrollController) {
            return SafeArea(
              child: ListView(
                controller: scrollController,
                padding: EdgeInsets.fromLTRB(
                  18,
                  4,
                  18,
                  18 + MediaQuery.of(sheetContext).viewInsets.bottom,
                ),
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: entry.displayImagePath == null
                            ? null
                            : () {
                                showDialog<void>(
                                  context: sheetContext,
                                  builder: (imageContext) => Dialog(
                                    insetPadding: const EdgeInsets.all(20),
                                    child: ConstrainedBox(
                                      constraints:
                                          const BoxConstraints(maxWidth: 420),
                                      child: LayoutBuilder(
                                        builder: (context, constraints) =>
                                            InteractiveViewer(
                                          child: _CatalogImage(
                                              entry: entry,
                                              size: constraints.maxWidth),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                        child: _CatalogImage(entry: entry, size: 100),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              entry.displayName(
                                  locale: Localizations.localeOf(context)
                                      .toLanguageTag()),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _entrySubtitle(context, entry),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.62),
                              ),
                            ),
                            if (entry.isMachineTranslated(
                                    Localizations.localeOf(context)
                                        .toLanguageTag()) &&
                                entry.originalName != null) ...[
                              const SizedBox(height: 5),
                              Text(
                                '${context.l10n.catalogOriginalName} ${entry.originalName}',
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                            if (!entry.hasMainImage) ...[
                              const SizedBox(height: 5),
                              Text(_imageStatus(context, entry),
                                  style: theme.textTheme.bodySmall),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    AppStrings.translations(context).catalogAddConfirm,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.initialFolder == null
                        ? context.l10n.catalogPickFolder
                        : context.l10n.catalogDefaultFolder(
                            widget.initialFolder!.nameFor(context.l10n)),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.62),
                    ),
                  ),
                  if (ownedCount > 0) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF4D8),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.info_outline_rounded,
                            size: 18,
                            color: Color(0xFF9A6A12),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              context.l10n.catalogAlreadyOwned(ownedCount),
                              style: const TextStyle(
                                color: Color(0xFF6E4A08),
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(sheetContext),
                          child: Text(context.l10n.cancel),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _CatalogAddButton(
                            key: const Key('catalog-add-sheet-button'),
                            label: context.l10n.catalogAddOwned,
                            icon: Icons.add_rounded,
                            expanded: true,
                            onPressed: () async {
                              Navigator.pop(sheetContext);
                              if (!parentContext.mounted) return;
                              final added =
                                  await showCatalogGoodsImportFlowForEntry(
                                parentContext,
                                entry: entry,
                                initialFolder: widget.initialFolder,
                              );
                              if (added && mounted) {
                                setState(() {});
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        final theme = Theme.of(context);
        final palette = theme.extension<DeokivePalette>()!;
        final displayEntries = _displayEntries(appState);
        final entries = _filteredEntries(
            displayEntries, Localizations.localeOf(context).toLanguageTag());
        final totalDisplayCount = displayEntries.length;
        final categories = _displayCategories(displayEntries);

        return Scaffold(
          appBar: deokiveAppBar(
            screenTitle: context.l10n.homeOpenCatalog,
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 14),
                child: Center(
                  child: Text(
                    '${entries.length}/$totalDisplayCount',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.62),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _query = value),
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: context.l10n.catalogSearch,
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _query.isEmpty
                          ? null
                          : IconButton(
                              tooltip: context.l10n.catalogClearSearch,
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _query = '');
                              },
                              icon: const Icon(Icons.close_rounded),
                            ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 42,
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    children: [
                      _FilterChip(
                        label: context.l10n.catalogAll,
                        selected: _includedCategories.isEmpty &&
                            _excludedCategories.isEmpty,
                        color: palette.primary,
                        onTap: () => setState(() {
                          _includedCategories.clear();
                          _excludedCategories.clear();
                        }),
                      ),
                      for (final category in categories) ...[
                        const SizedBox(width: 8),
                        _FilterChip(
                          label: goodsCategoryLabel(category, context.l10n),
                          selected: _includedCategories.contains(category),
                          excluded: _excludedCategories.contains(category),
                          color: palette.primary,
                          onTap: () => _cycleCategory(category),
                        ),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      if (_selecting)
                        Text(
                            context.l10n
                                .catalogSelected(_selectedEntries.length),
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: palette.primary,
                              fontWeight: FontWeight.w800,
                            )),
                      const Spacer(),
                      TextButton.icon(
                        key: const Key('catalog-multi-select'),
                        onPressed:
                            _batchImporting || _importingEntryKeys.isNotEmpty
                                ? null
                                : () => setState(() {
                                      _selecting = !_selecting;
                                      _selectedEntries.clear();
                                    }),
                        icon: Icon(_selecting
                            ? Icons.close_rounded
                            : Icons.checklist_rounded),
                        label: Text(_selecting
                            ? context.l10n.catalogCancelSelection
                            : context.l10n.catalogMultiSelect),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: entries.isEmpty
                      ? const _EmptyCatalogResult()
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                          itemCount: entries.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final entry = entries[index];
                            final ownedCount = matchingCatalogGoodsItems(
                              goodsItems: appState.goodsItems,
                              entry: entry,
                            ).fold<int>(0, (sum, item) => sum + item.quantity);
                            return _CatalogListTile(
                              entry: entry,
                              ownedCount: ownedCount,
                              isAdding: _importingEntryKeys
                                  .contains(_identityKey(entry)),
                              isSelecting: _selecting,
                              isSelected: _selectedEntries
                                  .containsKey(_identityKey(entry)),
                              onSelect: _batchImporting
                                  ? null
                                  : () => _toggleSelection(entry),
                              onPreview: () =>
                                  _showAddSheet(context, appState, entry),
                              onAdd: () => _addEntryFromList(context, entry),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: _selecting
              ? SafeArea(
                  top: false,
                  minimum: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  child: FilledButton.icon(
                    key: const Key('catalog-add-selected'),
                    onPressed: _batchImporting || _selectedEntries.isEmpty
                        ? null
                        : _addSelectedEntries,
                    icon: const Icon(Icons.add_rounded),
                    label: Text(_batchImporting
                        ? context.l10n.catalogAdding
                        : context.l10n
                            .catalogAddSelected(_selectedEntries.length)),
                  ),
                )
              : null,
        );
      },
    );
  }
}

class _CatalogListTile extends StatelessWidget {
  final GoodsCatalogEntry entry;
  final int ownedCount;
  final bool isAdding;
  final bool isSelecting;
  final bool isSelected;
  final VoidCallback? onSelect;
  final VoidCallback onPreview;
  final Future<void> Function() onAdd;

  const _CatalogListTile({
    required this.entry,
    required this.ownedCount,
    required this.isAdding,
    required this.isSelecting,
    required this.isSelected,
    required this.onSelect,
    required this.onPreview,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = theme.extension<DeokivePalette>()!;
    final onTap = isSelecting ? onSelect : onPreview;
    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? palette.primary
                : ownedCount > 0
                    ? palette.primary.withValues(alpha: 0.32)
                    : theme.colorScheme.outline.withValues(alpha: 0.5),
          ),
        ),
        child: Row(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: onTap,
              child: _CatalogImage(entry: entry, size: 66),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.displayName(
                            locale: Localizations.localeOf(context)
                                .toLanguageTag()),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 14.5,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _entrySubtitle(context, entry),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.58),
                        ),
                      ),
                      if (entry.imageRole == 'reference' ||
                          entry.imageRole == 'unverified') ...[
                        const SizedBox(height: 4),
                        Text(
                          _imageStatus(context, entry),
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: palette.primary),
                        ),
                      ],
                      if (ownedCount > 0) ...[
                        const SizedBox(height: 7),
                        Text(
                          context.l10n.catalogOwnedCount(ownedCount),
                          style: TextStyle(
                            color: palette.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            if (isSelecting)
              Checkbox(
                key: const Key('catalog-entry-checkbox'),
                value: isSelected,
                onChanged: onSelect == null ? null : (_) => onSelect!(),
              )
            else
              _CatalogAddButton(
                key: const Key('catalog-add-list-button'),
                label: isAdding
                    ? context.l10n.catalogAdding
                    : context.l10n.catalogAdd,
                icon: isAdding ? Icons.more_horiz_rounded : Icons.add_rounded,
                disabled: isAdding,
                onPressed: () async => onAdd(),
              ),
          ],
        ),
      ),
    );
  }
}

class _CatalogAddButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool disabled;
  final bool expanded;
  final Future<void> Function()? onPressed;

  const _CatalogAddButton({
    super.key,
    required this.label,
    required this.icon,
    this.disabled = false,
    this.expanded = false,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final background = disabled
        ? colorScheme.surfaceContainerHighest
        : colorScheme.primary.withValues(alpha: 0.12);
    final foreground = disabled
        ? colorScheme.onSurfaceVariant.withValues(alpha: 0.72)
        : colorScheme.primary;
    return SizedBox(
      height: expanded ? 40 : 34,
      width: expanded ? 156 : 84,
      child: FilledButton.icon(
        onPressed: disabled || onPressed == null ? null : () => onPressed!(),
        icon: Icon(icon, size: expanded ? 16 : 14),
        label: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.visible,
            softWrap: false,
            style: TextStyle(
              color: foreground,
              fontSize: expanded ? 13 : 11.5,
              fontWeight: FontWeight.w900,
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
          backgroundColor: background,
          foregroundColor: foreground,
          disabledBackgroundColor: colorScheme.surfaceContainerHighest,
          disabledForegroundColor:
              colorScheme.onSurfaceVariant.withValues(alpha: 0.72),
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.symmetric(horizontal: expanded ? 14 : 9),
          shape: const StadiumBorder(),
          side: BorderSide(
            color: disabled
                ? colorScheme.outlineVariant
                : colorScheme.primary.withValues(alpha: 0.24),
          ),
          textStyle: TextStyle(
            fontSize: expanded ? 13 : 12,
            fontWeight: FontWeight.w800,
            height: 1,
            letterSpacing: 0,
            fontFamilyFallback: const [
              'Malgun Gothic',
              'Apple SD Gothic Neo',
            ],
            shadows: const [],
          ),
        ).copyWith(
          overlayColor: WidgetStatePropertyAll(
            colorScheme.primary.withValues(alpha: disabled ? 0 : 0.10),
          ),
        ),
      ),
    );
  }
}

class _CatalogImage extends StatelessWidget {
  final GoodsCatalogEntry entry;
  final double size;

  const _CatalogImage({
    required this.entry,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return CatalogEntryImage(
      entry: entry,
      width: size,
      height: size,
      borderRadius: 16,
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final bool excluded;
  final Color color;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    this.excluded = false,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final active = selected || excluded;
    final tint = excluded ? scheme.error : color;
    return ActionChip(
      onPressed: onTap,
      label: Text(label,
          semanticsLabel: excluded
              ? context.l10n.catalogCategoryExcluded(label)
              : selected
                  ? context.l10n.catalogCategoryIncluded(label)
                  : label),
      avatar: active
          ? Icon(excluded ? Icons.remove_circle_outline : Icons.check_rounded,
              size: 16, color: tint)
          : null,
      backgroundColor:
          active ? tint.withValues(alpha: 0.13) : Colors.transparent,
      side: BorderSide(
        color: active
            ? tint.withValues(alpha: 0.45)
            : scheme.outline.withValues(alpha: 0.55),
      ),
      labelStyle: TextStyle(
        color: active ? tint : scheme.onSurface,
        decoration: excluded ? TextDecoration.lineThrough : null,
        decorationColor: tint,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _EmptyCatalogResult extends StatelessWidget {
  const _EmptyCatalogResult();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 42,
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.34),
            ),
            const SizedBox(height: 12),
            Text(
              context.l10n.catalogNoResults,
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 4),
            Text(
              context.l10n.catalogTryAnother,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

String _entrySubtitle(BuildContext context, GoodsCatalogEntry entry) {
  final parts = [
    entry.seriesName,
    entry.characterName,
    goodsCategoryLabel(entry.normalizedCategory, context.l10n),
    entry.sourceStore,
  ]
      .whereType<String>()
      .map((value) => value.trim())
      .where((value) => value.isNotEmpty)
      .toList();
  if (parts.isEmpty) return context.l10n.collectionNoDetails;
  return parts.join(' · ');
}

String _imageStatus(BuildContext context, GoodsCatalogEntry entry) =>
    entry.isReferenceImage
        ? context.l10n.catalogReferenceImage
        : context.l10n.catalogProductPhotoPending;
