import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../l10n/collection_labels.dart';
import '../models/goods_catalog_entry.dart';
import 'catalog_entry_image.dart';

/// Goods-name input that opens a catalog picker dialog when tapped.
/// Selecting a row fills the form from the read-only public DB.
class GoodsNameSearchField extends StatefulWidget {
  final TextEditingController controller;
  final List<GoodsCatalogEntry> catalog;
  final ValueChanged<GoodsCatalogEntry>? onCatalogSelected;
  final ValueChanged<String>? onChanged;

  const GoodsNameSearchField({
    super.key,
    required this.controller,
    required this.catalog,
    this.onCatalogSelected,
    this.onChanged,
  });

  @override
  State<GoodsNameSearchField> createState() => _GoodsNameSearchFieldState();
}

class _GoodsNameSearchFieldState extends State<GoodsNameSearchField> {
  Future<void> _openPicker() async {
    final picked = await showDialog<GoodsCatalogEntry>(
      context: context,
      builder: (_) => _GoodsCatalogPickerDialog(
        catalog: widget.catalog,
        initialQuery: widget.controller.text.trim(),
        actionLabel: context.l10n.collectionSelect,
      ),
    );
    if (picked == null || !mounted) return;
    final name = picked.displayName(
        locale: Localizations.localeOf(context).toLanguageTag());
    widget.controller.text = name;
    widget.onCatalogSelected?.call(picked);
    widget.onChanged?.call(name);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return TextFormField(
      controller: widget.controller,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        labelText: l.catalogNameInput,
        helperText: l.catalogNameHint,
        helperMaxLines: 2,
        prefixIcon: const Icon(Icons.inventory_2_outlined),
        suffixIcon: IconButton(
          tooltip: l.catalogPickerTitle,
          icon: const Icon(Icons.search_rounded),
          onPressed: _openPicker,
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return l.catalogNameRequired;
        }
        return null;
      },
    );
  }
}

/// Open the catalog picker dialog standalone.
/// Returns the picked entry, or null on cancel.
Future<GoodsCatalogEntry?> showGoodsCatalogPicker(
  BuildContext context, {
  required List<GoodsCatalogEntry> catalog,
  String initialQuery = '',
  int Function(GoodsCatalogEntry entry)? ownedCountBuilder,
  String? actionLabel,
}) {
  return showDialog<GoodsCatalogEntry>(
    context: context,
    builder: (_) => _GoodsCatalogPickerDialog(
      catalog: catalog,
      initialQuery: initialQuery,
      actionLabel: actionLabel ?? context.l10n.collectionSelect,
      ownedCountBuilder: ownedCountBuilder,
    ),
  );
}

class _GoodsCatalogPickerDialog extends StatefulWidget {
  final List<GoodsCatalogEntry> catalog;
  final String initialQuery;
  final String actionLabel;
  final int Function(GoodsCatalogEntry entry)? ownedCountBuilder;

  const _GoodsCatalogPickerDialog({
    required this.catalog,
    required this.initialQuery,
    required this.actionLabel,
    this.ownedCountBuilder,
  });

  @override
  State<_GoodsCatalogPickerDialog> createState() =>
      _GoodsCatalogPickerDialogState();
}

class _GoodsCatalogPickerDialogState extends State<_GoodsCatalogPickerDialog> {
  late final TextEditingController _searchController;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);
    _query = widget.initialQuery;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matches(GoodsCatalogEntry entry, String q) {
    final lower = q.toLowerCase();
    if (entry.searchNames.any((name) => name.toLowerCase().contains(lower)))
      return true;
    if (entry.characterName.toLowerCase().contains(lower)) return true;
    if (entry.affiliation.toLowerCase().contains(lower)) return true;
    if (entry.sourceStore.toLowerCase().contains(lower)) return true;
    if ((entry.seriesName ?? '').toLowerCase().contains(lower)) return true;
    if ((entry.barcode ?? '').contains(lower) ||
        (entry.collectionBarcode ?? '').contains(lower)) return true;
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final q = _query.trim();
    final results = q.isEmpty
        ? const <GoodsCatalogEntry>[]
        : widget.catalog
            .where((e) => !e.isCollectionParent && _matches(e, q))
            .toList();

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520, maxHeight: 640),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
              child: Row(
                children: [
                  const Icon(Icons.search_rounded),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      context.l10n.catalogPickerTitle,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w800),
                    ),
                  ),
                  IconButton(
                    tooltip: context.l10n.close,
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: context.l10n.catalogPickerSearch,
                  isDense: true,
                  prefixIcon: const Icon(Icons.search_rounded, size: 18),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: context.l10n.catalogClearSearch,
                          icon: const Icon(Icons.close_rounded, size: 16),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: q.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          context.l10n.catalogPickerPrompt,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.55),
                            fontSize: 13,
                          ),
                        ),
                      ),
                    )
                  : results.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              context.l10n.catalogPickerEmpty,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.55),
                                fontSize: 13,
                              ),
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: results.length,
                          separatorBuilder: (_, __) =>
                              Divider(height: 1, color: theme.dividerColor),
                          itemBuilder: (context, i) => _CatalogRow(
                            entry: results[i],
                            actionLabel: widget.actionLabel,
                            ownedCount:
                                widget.ownedCountBuilder?.call(results[i]) ?? 0,
                          ),
                        ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  if (q.isNotEmpty)
                    Expanded(
                      child: Text(
                        context.l10n.catalogPickerCount(results.length),
                        style: TextStyle(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6),
                          fontSize: 12,
                        ),
                      ),
                    )
                  else
                    const Spacer(),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(context.l10n.cancel),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CatalogRow extends StatelessWidget {
  final GoodsCatalogEntry entry;
  final String actionLabel;
  final int ownedCount;

  const _CatalogRow({
    required this.entry,
    required this.actionLabel,
    required this.ownedCount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subtitle = [
      if (entry.characterName.isNotEmpty) entry.characterName,
      if (entry.affiliation.isNotEmpty) entry.affiliation,
      if (entry.sourceStore.isNotEmpty) entry.sourceStore,
    ].join(' · ');
    final priceText =
        entry.officialPriceJpy == null ? null : '¥${entry.officialPriceJpy}';
    return InkWell(
      onTap: () => Navigator.pop(context, entry),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Thumbnail(entry: entry),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.displayName(
                        locale:
                            Localizations.localeOf(context).toLanguageTag()),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  if (subtitle.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                  if (entry.normalizedCategory.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      goodsCategoryLabel(
                          entry.normalizedCategory, context.l10n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.45),
                      ),
                    ),
                  ],
                  if (ownedCount > 0) ...[
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color:
                            theme.colorScheme.primary.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        context.l10n.catalogPickerOwned(ownedCount),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (priceText != null)
                  Text(
                    priceText,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                const SizedBox(height: 8),
                _CatalogPickerActionButton(
                  onPressed: () => Navigator.pop(context, entry),
                  label: actionLabel,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CatalogPickerActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _CatalogPickerActionButton({
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final background = colorScheme.primary.withValues(alpha: 0.10);
    final foreground = colorScheme.primary;
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 86, minHeight: 32),
      child: Material(
        color: background,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          overlayColor: WidgetStatePropertyAll(
            colorScheme.primary.withValues(alpha: 0.10),
          ),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            child: IconTheme(
              data: IconThemeData(color: foreground),
              child: DefaultTextStyle(
                style: TextStyle(
                  color: foreground,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  height: 1,
                  letterSpacing: 0,
                  fontFamilyFallback: ['Malgun Gothic', 'Apple SD Gothic Neo'],
                  shadows: [],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add_rounded, size: 16),
                    const SizedBox(width: 5),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.visible,
                          softWrap: false,
                          style: TextStyle(
                            color: foreground,
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            height: 1,
                            letterSpacing: 0,
                            fontFamilyFallback: [
                              'Malgun Gothic',
                              'Apple SD Gothic Neo',
                            ],
                            shadows: [],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  final GoodsCatalogEntry entry;

  const _Thumbnail({required this.entry});

  @override
  Widget build(BuildContext context) {
    return CatalogEntryImage(
      entry: entry,
      width: 56,
      height: 56,
      borderRadius: 8,
    );
  }
}
