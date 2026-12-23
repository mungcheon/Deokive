import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../config/cloud_archive_config.dart';
import '../l10n/app_strings.dart';
import '../l10n/collection_labels.dart';
import '../models/folder_item.dart';
import '../models/goods_item.dart';
import '../state/app_state.dart';
import '../widgets/goods_item_image.dart';
import '../widgets/manual_sort_tile.dart';
import 'add_goods_screen.dart';
import 'goods_detail_screen.dart';
import 'goods_search_screen.dart';
import 'ledger_screen.dart';
import 'wishlist_share_screen.dart';

List<PopupMenuEntry<GoodsSortType>> goodsSortMenuItems(BuildContext context) =>
    [
      for (final sort in const [
        GoodsSortType.nameAsc,
        GoodsSortType.seriesAsc,
        GoodsSortType.characterAsc,
        GoodsSortType.categoryAsc,
        GoodsSortType.priceAsc,
        GoodsSortType.priceDesc,
        GoodsSortType.quantityDesc,
        GoodsSortType.purchaseDateNewest,
        GoodsSortType.purchaseDateOldest,
        GoodsSortType.releaseDateNewest,
        GoodsSortType.releaseDateOldest,
        GoodsSortType.favoritesFirst,
        GoodsSortType.custom,
      ])
        PopupMenuItem(value: sort, child: Text(sort.labelFor(context.l10n))),
    ];

class FolderDetailContent extends StatefulWidget {
  final FolderItem? folder;
  final bool favoritesOnly;
  final VoidCallback onBack;

  const FolderDetailContent({
    super.key,
    required this.folder,
    required this.favoritesOnly,
    required this.onBack,
  });

  @override
  State<FolderDetailContent> createState() => _FolderDetailContentState();
}

class _FolderDetailContentState extends State<FolderDetailContent> {
  bool selectionMode = false;
  bool listViewMode = false;
  final Set<String> selectedIds = {};
  GoodsSortType? sortType;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    sortType ??= context.read<AppState>().defaultGoodsSortType;
  }

  void toggleSelection(String id) {
    setState(() {
      if (selectedIds.contains(id)) {
        selectedIds.remove(id);
      } else {
        selectedIds.add(id);
      }
    });
  }

  void exitSelectionMode() {
    setState(() {
      selectionMode = false;
      selectedIds.clear();
    });
  }

  Future<void> _confirmBulkDelete(AppState appState) async {
    final count = selectedIds.length;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppStrings.translations(context).deleteGoodsTitle),
        content:
            Text(AppStrings.translations(context).deleteGoodsPrompt(count)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(context.l10n.deleteAction),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    appState.deleteGoodsByIds(selectedIds);
    if (!mounted) return;
    exitSelectionMode();
  }

  Future<void> openMoveDialog(AppState appState) async {
    String? selectedFolderId;
    final targetFolders = appState.folders
        .where(
          (folder) => widget.favoritesOnly || folder.id != widget.folder!.id,
        )
        .toList();

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(context.l10n.collectionMoveFolder),
              content: targetFolders.isEmpty
                  ? Text(context.l10n.collectionNoDestination)
                  : DropdownButtonFormField<String>(
                      initialValue: selectedFolderId,
                      decoration: InputDecoration(
                        labelText: context.l10n.collectionDestination,
                      ),
                      items: targetFolders
                          .map(
                            (folder) => DropdownMenuItem(
                              value: folder.id,
                              child: Text(folder.nameFor(context.l10n)),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setDialogState(() {
                          selectedFolderId = value;
                        });
                      },
                    ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(context.l10n.cancel),
                ),
                FilledButton(
                  onPressed: selectedFolderId == null
                      ? null
                      : () {
                          appState.moveGoodsToFolder(
                              selectedIds, selectedFolderId!);
                          Navigator.pop(dialogContext);
                          exitSelectionMode();
                        },
                  child: Text(context.l10n.collectionMove),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> openAddGoods(AppState appState) async {
    if (widget.folder == null) return;

    final result = await Navigator.push<GoodsItem>(
      context,
      MaterialPageRoute(
        builder: (_) => AddGoodsScreen(folder: widget.folder!),
      ),
    );

    if (result != null) {
      appState.addGoods(result);
    }
  }

  Future<void> openGoodsSearch(AppState appState) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GoodsSearchScreen(
          folder: widget.favoritesOnly ? null : widget.folder,
          favoritesOnly: widget.favoritesOnly,
          folderIds: widget.favoritesOnly
              ? null
              : widget.folder == null
                  ? null
                  : {widget.folder!.id},
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        List<GoodsItem> items = widget.favoritesOnly
            ? appState.favoriteGoods()
            : appState.goodsForFolder(widget.folder!.id);

        final appliedSort = sortType ?? appState.defaultGoodsSortType;
        items = appState.sortGoods(items, appliedSort);
        final manualSort =
            appliedSort == GoodsSortType.custom && !selectionMode;

        Widget sortableCard(GoodsItem item, Widget card) {
          if (!manualSort) return card;
          return ManualSortTile(
            key: ValueKey('manual-goods-${item.id}'),
            scope: widget.favoritesOnly
                ? 'favorites'
                : 'goods:${widget.folder!.id}',
            itemId: item.id,
            onMove: (from, to) {
              if (widget.favoritesOnly) {
                appState.reorderFavorites(from, to);
              } else {
                appState.reorderGoods(widget.folder!.id, from, to);
              }
            },
            child: card,
          );
        }

        return Column(
          children: [
            if (!selectionMode &&
                !widget.favoritesOnly &&
                widget.folder?.isSystemWishlist == true)
              ListTile(
                leading: const Icon(Icons.qr_code_rounded),
                title: Text(context.l10n.wishShare),
                subtitle: Text(context.l10n.wishHint),
                trailing: const Icon(Icons.ios_share_rounded),
                onTap: () {
                  final locale = context.l10n.localeName;
                  Navigator.of(context).push(MaterialPageRoute<void>(
                    builder: (_) => WishlistShareScreen(
                      items: items,
                      nameFor: (item) =>
                          appState.localizedGoodsName(item, locale),
                      ownerKey: appState.wishlistOwnerKey,
                      enabled: CloudArchiveConfig.configured,
                    ),
                  ));
                },
              ),
            if (!selectionMode &&
                widget.folder != null &&
                !widget.folder!.isSystemWishlist)
              ListTile(
                leading: const Icon(Icons.receipt_long_outlined),
                title:
                    Text(AppStrings.translations(context).folderPurchaseCost),
                subtitle: Text(folderPurchaseTotal(
                  appState,
                  folderPurchases(appState, widget.folder!.id),
                )),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => LedgerScreen(folderId: widget.folder!.id),
                  ),
                ),
              ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                border: Border(
                  bottom: BorderSide(
                    color: Theme.of(context)
                        .colorScheme
                        .outline
                        .withValues(alpha: 0.4),
                  ),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    tooltip: context.l10n.collectionSearch,
                    onPressed: () => openGoodsSearch(appState),
                    icon: const Icon(Icons.search_rounded),
                  ),
                  if (!selectionMode)
                    IconButton(
                      tooltip: listViewMode
                          ? context.l10n.collectionGridView
                          : context.l10n.collectionListView,
                      onPressed: () {
                        setState(() {
                          listViewMode = !listViewMode;
                        });
                      },
                      icon: Icon(
                        listViewMode
                            ? Icons.grid_view_rounded
                            : Icons.view_list_rounded,
                      ),
                    ),
                  const Spacer(),
                  if (!selectionMode)
                    TextButton(
                      onPressed: items.isEmpty
                          ? null
                          : () {
                              setState(() {
                                selectionMode = true;
                              });
                            },
                      child: Text(context.l10n.collectionSelect),
                    ),
                  if (!selectionMode)
                    PopupMenuButton<GoodsSortType>(
                      tooltip: context.l10n.collectionSort,
                      initialValue: appliedSort,
                      onSelected: (value) {
                        setState(() {
                          sortType = value;
                        });
                        appState.setDefaultGoodsSortType(value);
                      },
                      itemBuilder: goodsSortMenuItems,
                      icon: const Icon(Icons.sort),
                    ),
                  if (selectionMode) ...[
                    TextButton(
                      onPressed: exitSelectionMode,
                      child: Text(context.l10n.cancel),
                    ),
                    Builder(builder: (context) {
                      final allSelected = items.isNotEmpty &&
                          items.every((g) => selectedIds.contains(g.id));
                      return TextButton(
                        onPressed: items.isEmpty
                            ? null
                            : () {
                                setState(() {
                                  if (allSelected) {
                                    selectedIds.clear();
                                  } else {
                                    selectedIds
                                      ..clear()
                                      ..addAll(items.map((g) => g.id));
                                  }
                                });
                              },
                        child: Text(allSelected
                            ? context.l10n.collectionDeselectAll
                            : context.l10n.collectionSelectAll),
                      );
                    }),
                    IconButton(
                      onPressed: selectedIds.isEmpty
                          ? null
                          : () => openMoveDialog(appState),
                      icon: const Icon(Icons.drive_file_move_outline),
                    ),
                    IconButton(
                      onPressed: selectedIds.isEmpty
                          ? null
                          : () => _confirmBulkDelete(appState),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ],
                ],
              ),
            ),
            if (manualSort && items.length > 1)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: ManualSortHint(),
              ),
            Expanded(
              child: items.isEmpty
                  ? Center(
                      child: Text(
                        context.l10n.collectionEmpty,
                        style: const TextStyle(fontSize: 16),
                      ),
                    )
                  : listViewMode
                      ? ListView.separated(
                          padding: const EdgeInsets.all(16),
                          itemCount: items.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            final selected = selectedIds.contains(item.id);
                            final card = _GoodsListRow(
                              item: item,
                              selected: selected,
                              selectionMode: selectionMode,
                              onTap: () {
                                if (selectionMode) {
                                  toggleSelection(item.id);
                                } else {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => GoodsDetailScreen(
                                        item: item,
                                        galleryItems: items,
                                      ),
                                    ),
                                  );
                                }
                              },
                              onFavoriteTap: () =>
                                  appState.toggleFavorite(item.id),
                            );
                            return sortableCard(item, card);
                          },
                        )
                      : Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1300),
                            child: GridView.builder(
                              padding: const EdgeInsets.all(16),
                              itemCount: items.length,
                              gridDelegate:
                                  const SliverGridDelegateWithMaxCrossAxisExtent(
                                maxCrossAxisExtent: 220,
                                mainAxisSpacing: 12,
                                crossAxisSpacing: 12,
                                childAspectRatio: 0.78,
                              ),
                              itemBuilder: (context, index) {
                                final item = items[index];
                                final selected = selectedIds.contains(item.id);

                                final card = InkWell(
                                  borderRadius: BorderRadius.circular(18),
                                  onTap: () {
                                    if (selectionMode) {
                                      toggleSelection(item.id);
                                    } else {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => GoodsDetailScreen(
                                            item: item,
                                            galleryItems: items,
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: colorScheme.surface,
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(
                                        color: selected
                                            ? colorScheme.primary
                                            : colorScheme.outline
                                                .withValues(alpha: 0.25),
                                        width: selected ? 2 : 1,
                                      ),
                                    ),
                                    child: Stack(
                                      children: [
                                        Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            AspectRatio(
                                              aspectRatio: 1.0,
                                              child: Container(
                                                width: double.infinity,
                                                clipBehavior: Clip.antiAlias,
                                                decoration: BoxDecoration(
                                                  color: colorScheme
                                                      .surfaceContainerHighest,
                                                  borderRadius:
                                                      const BorderRadius
                                                          .vertical(
                                                    top: Radius.circular(17),
                                                  ),
                                                ),
                                                child: GoodsItemImage(
                                                  item: item,
                                                  placeholderIconSize: 34,
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                        vertical: 8),
                                                child: Center(
                                                  child: Text(
                                                    appState.localizedGoodsName(
                                                        item,
                                                        context
                                                            .l10n.localeName),
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    textAlign: TextAlign.center,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      fontSize: 13,
                                                    ).copyWith(
                                                      color:
                                                          colorScheme.onSurface,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        if (!selectionMode)
                                          Positioned(
                                            top: 10,
                                            right: 10,
                                            child: GestureDetector(
                                              onTap: () => appState
                                                  .toggleFavorite(item.id),
                                              child: CircleAvatar(
                                                radius: 14,
                                                backgroundColor: colorScheme
                                                    .surface
                                                    .withValues(alpha: 0.92),
                                                child: Icon(
                                                  item.isFavorite
                                                      ? Icons.favorite
                                                      : Icons.favorite_border,
                                                  size: 16,
                                                  color: item.isFavorite
                                                      ? Colors.pink
                                                      : colorScheme.onSurface
                                                          .withValues(
                                                              alpha: 0.6),
                                                ),
                                              ),
                                            ),
                                          ),
                                        if (selectionMode)
                                          Positioned(
                                            top: 10,
                                            right: 10,
                                            child: CircleAvatar(
                                              radius: 13,
                                              backgroundColor: selected
                                                  ? colorScheme.primary
                                                  : colorScheme.surface,
                                              child: Icon(
                                                selected
                                                    ? Icons.check
                                                    : Icons.circle_outlined,
                                                size: 16,
                                                color: selected
                                                    ? Colors.white
                                                    : colorScheme.onSurface
                                                        .withValues(alpha: 0.6),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                                return sortableCard(item, card);
                              },
                            ),
                          ),
                        ),
            ),
          ],
        );
      },
    );
  }
}

class _GoodsListRow extends StatelessWidget {
  final GoodsItem item;
  final bool selected;
  final bool selectionMode;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const _GoodsListRow({
    required this.item,
    required this.selected,
    required this.selectionMode,
    required this.onTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final subtitleParts = [
      item.seriesName,
      item.characterName,
      goodsCategoryLabel(item.category, context.l10n),
    ].where((value) => value.trim().isNotEmpty).toList();

    return Material(
      color: colorScheme.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected
                  ? colorScheme.primary
                  : colorScheme.outline.withValues(alpha: 0.28),
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  width: 64,
                  height: 64,
                  color: colorScheme.surfaceContainerHighest,
                  child: GoodsItemImage(
                    item: item,
                    placeholderIconSize: 28,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context
                          .read<AppState>()
                          .localizedGoodsName(item, context.l10n.localeName),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitleParts.isEmpty
                          ? context.l10n.collectionNoDetails
                          : subtitleParts.join(' · '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: colorScheme.onSurface.withValues(alpha: 0.58),
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      context.l10n.collectionItemQuantity(item.quantity),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (selectionMode)
                Icon(
                  selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                  color: selected
                      ? colorScheme.primary
                      : colorScheme.onSurface.withValues(alpha: 0.42),
                )
              else
                IconButton(
                  tooltip: item.isFavorite
                      ? context.l10n.collectionFavoriteRemove
                      : context.l10n.collectionFavorites,
                  onPressed: onFavoriteTap,
                  icon: Icon(
                    item.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: item.isFavorite
                        ? Colors.pink
                        : colorScheme.onSurface.withValues(alpha: 0.56),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
