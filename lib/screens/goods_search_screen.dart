import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_strings.dart';
import '../l10n/collection_labels.dart';
import '../models/folder_item.dart';
import '../models/goods_item.dart';
import '../state/app_state.dart';
import '../widgets/goods_item_image.dart';
import 'goods_detail_screen.dart';
import '../widgets/deokive_header_title.dart';

class GoodsSearchScreen extends StatefulWidget {
  final FolderItem? folder;
  final bool favoritesOnly;
  final Set<String>? folderIds;

  const GoodsSearchScreen({
    super.key,
    required this.folder,
    required this.favoritesOnly,
    this.folderIds,
  });

  @override
  State<GoodsSearchScreen> createState() => _GoodsSearchScreenState();
}

class _GoodsSearchScreenState extends State<GoodsSearchScreen> {
  final TextEditingController searchController = TextEditingController();
  String query = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<GoodsItem> _baseItems(AppState appState) {
    if (widget.folderIds != null) {
      return appState.goodsItems
          .where((item) => widget.folderIds!.contains(item.folderId))
          .toList();
    }
    if (widget.favoritesOnly) {
      return appState.favoriteGoods();
    }
    if (widget.folder != null) {
      return appState.goodsForFolder(widget.folder!.id);
    }
    return appState.goodsItems;
  }

  List<GoodsItem> _filteredItems(AppState appState) {
    final normalizedQuery = query.trim().toLowerCase();
    final items = _baseItems(appState);
    if (normalizedQuery.isEmpty) {
      return [];
    }

    final filtered = items.where((item) {
      final target = [
        item.name,
        appState.localizedGoodsName(item, context.l10n.localeName),
        item.seriesName,
        item.category,
        goodsCategoryLabel(item.category, context.l10n),
        item.companyName ?? '',
        item.barcode ?? '',
        item.memo ?? '',
        item.storageLocation ?? '',
      ].join(' ').toLowerCase();
      return target.contains(normalizedQuery);
    }).toList();

    return appState.sortGoods(filtered, appState.defaultGoodsSortType);
  }

  String _folderName(AppState appState, GoodsItem item) {
    final folder = appState.folders.where((value) => value.id == item.folderId);
    if (folder.isEmpty) {
      return context.l10n.collectionNoFolder;
    }
    return folder.first.nameFor(context.l10n);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        final results = _filteredItems(appState);

        return Scaffold(
          appBar: deokiveAppBar(screenTitle: context.l10n.collectionSearch),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: searchController,
                autofocus: true,
                onChanged: (value) {
                  setState(() {
                    query = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: context.l10n.collectionSearchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: query.isEmpty
                      ? null
                      : IconButton(
                          onPressed: () {
                            searchController.clear();
                            setState(() {
                              query = '';
                            });
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
              ),
              const SizedBox(height: 16),
              if (query.trim().isEmpty)
                _SearchGuideCard(
                  text: context.l10n.collectionSearchInstructions,
                )
              else if (results.isEmpty)
                _SearchGuideCard(
                  text: context.l10n.collectionSearchEmpty,
                )
              else
                ...results.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => GoodsDetailScreen(item: item),
                            ),
                          );
                        },
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: SizedBox(
                            width: 54,
                            height: 54,
                            child: GoodsItemImage(item: item),
                          ),
                        ),
                        title: Text(
                          appState.localizedGoodsName(
                              item, context.l10n.localeName),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                          '${_folderName(appState, item)} · ${item.seriesName.isEmpty ? goodsCategoryLabel(item.category, context.l10n) : item.seriesName}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: const Icon(Icons.chevron_right),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _SearchGuideCard extends StatelessWidget {
  final String text;

  const _SearchGuideCard({required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
