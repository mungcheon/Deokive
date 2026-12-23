import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../l10n/collection_labels.dart';
import 'package:provider/provider.dart';

import '../models/goods_item.dart';
import '../state/app_state.dart';
import '../widgets/goods_item_image.dart';
import 'edit_goods_screen.dart';
import '../widgets/deokive_header_title.dart';

class GoodsDetailScreen extends StatefulWidget {
  final GoodsItem item;
  final List<GoodsItem> galleryItems;

  const GoodsDetailScreen({
    super.key,
    required this.item,
    this.galleryItems = const [],
  });

  @override
  State<GoodsDetailScreen> createState() => _GoodsDetailScreenState();
}

class _GoodsDetailScreenState extends State<GoodsDetailScreen> {
  late final PageController _goodsPageController;
  late int _currentPage;

  List<GoodsItem> get _initialGallery {
    final source = widget.galleryItems.isEmpty
        ? <GoodsItem>[widget.item]
        : widget.galleryItems;
    if (source.any((item) => item.id == widget.item.id)) {
      return source;
    }
    return [widget.item, ...source];
  }

  @override
  void initState() {
    super.initState();
    final initialIndex = _initialGallery.indexWhere(
      (candidate) => candidate.id == widget.item.id,
    );
    _currentPage = initialIndex < 0 ? 0 : initialIndex;
    _goodsPageController = PageController(initialPage: _currentPage);
  }

  @override
  void dispose() {
    _goodsPageController.dispose();
    super.dispose();
  }

  String formatDate(DateTime? date) {
    if (date == null) return '-';
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  String _formatPrice(int? amount, String currencyCode, AppState appState) {
    if (amount == null) return '-';
    final c = appState.currencyByCode(currencyCode);
    return '${c.symbol}$amount';
  }

  String priceCompareText(GoodsItem item, AppState appState) {
    final official = item.officialPrice;
    final paid = item.paidPrice;
    if (official == null || paid == null) return '-';
    final paidCur = appState.currencyByCode(item.priceCurrencyCode);
    final officialCur =
        appState.currencyByCode(item.effectiveOfficialPriceCurrencyCode);

    final officialInPaid =
        appState.convertCurrency(official, officialCur, paidCur);
    final diff = officialInPaid - paid;
    if (officialInPaid == 0) return '-';
    final ratePct = (diff / officialInPaid) * 100;
    final symbol = paidCur.symbol;

    if (diff == 0) return context.l10n.goodsAtListPrice;
    final crossCurrency = officialCur != paidCur;
    final l = context.l10n;
    final convertedNote = crossCurrency
        ? l.goodsConvertedListPrice('$symbol$officialInPaid')
        : '';
    final amount = '$symbol${diff.abs()}';
    final rate = ratePct.abs().toStringAsFixed(1);
    return (diff > 0
            ? l.goodsPriceSaved(amount, rate)
            : l.goodsPriceOver(amount, rate)) +
        convertedNote;
  }

  Future<void> _showPurchaseDialog(
    BuildContext context,
    AppState appState,
    GoodsItem currentItem,
  ) async {
    final targets = appState.owningFolders;
    if (targets.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.collectionNoDestination)),
      );
      return;
    }
    String? selectedFolderId = currentItem.wishlistTargetFolderId ??
        (targets.isNotEmpty ? targets.first.id : null);
    final chosen = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setLocalState) {
            return AlertDialog(
              title: Text(context.l10n.markAsPurchased),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(AppStrings.translations(context).moveToFolderPrompt),
                  const SizedBox(height: 12),
                  DropdownButton<String>(
                    value: selectedFolderId,
                    isExpanded: true,
                    items: targets
                        .map((folder) => DropdownMenuItem(
                              value: folder.id,
                              child: Text(folder.nameFor(context.l10n)),
                            ))
                        .toList(),
                    onChanged: (value) =>
                        setLocalState(() => selectedFolderId = value),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(context.l10n.cancel),
                ),
                FilledButton(
                  onPressed: selectedFolderId == null
                      ? null
                      : () => Navigator.pop(dialogContext, selectedFolderId),
                  child: Text(context.l10n.collectionMove),
                ),
              ],
            );
          },
        );
      },
    );
    if (chosen != null) {
      appState.markGoodsAsPurchased(currentItem.id, chosen);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.goodsMovedToFolder)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        final gallery = _liveGalleryItems(appState);
        if (_currentPage >= gallery.length) {
          _currentPage = gallery.length - 1;
        }
        final currentItem = gallery[_currentPage];

        return Scaffold(
          appBar: deokiveAppBar(
            screenTitle: context.l10n.goodsDetailTitle,
            actions: [
              if (currentItem.isWishlistItem)
                IconButton(
                  tooltip: context.l10n.markAsPurchased,
                  onPressed: () =>
                      _showPurchaseDialog(context, appState, currentItem),
                  icon: const Icon(Icons.shopping_bag_outlined),
                ),
              IconButton(
                onPressed: () => appState.toggleFavorite(currentItem.id),
                icon: Icon(
                  currentItem.isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: currentItem.isFavorite ? Colors.pink : null,
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EditGoodsScreen(item: currentItem),
                    ),
                  );
                },
                icon: const Icon(Icons.edit_outlined),
              ),
            ],
          ),
          body: Stack(
            children: [
              PageView.builder(
                controller: _goodsPageController,
                itemCount: gallery.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final pageItem = gallery[index];
                  return _GoodsDetailPage(
                    item: pageItem,
                    folderName: _folderNameFor(appState, pageItem),
                    appState: appState,
                    formatDate: formatDate,
                    formatPrice: _formatPrice,
                    priceCompareText: priceCompareText,
                  );
                },
              ),
              if (gallery.length > 1)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 12,
                  child: Center(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .surface
                            .withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: Theme.of(context)
                              .colorScheme
                              .outline
                              .withValues(alpha: 0.2),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: Text(
                          '${_currentPage + 1} / ${gallery.length}',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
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

  List<GoodsItem> _liveGalleryItems(AppState appState) {
    final byId = {
      for (final item in appState.goodsItems) item.id: item,
    };
    final items = <GoodsItem>[];
    final seen = <String>{};
    for (final item in _initialGallery) {
      final liveItem = byId[item.id] ?? item;
      if (seen.add(liveItem.id)) {
        items.add(liveItem);
      }
    }
    return items.isEmpty ? [widget.item] : items;
  }

  String _folderNameFor(AppState appState, GoodsItem item) {
    for (final folder in appState.folders) {
      if (folder.id == item.folderId) {
        return folder.nameFor(context.l10n);
      }
    }
    return '-';
  }
}

class _GoodsDetailPage extends StatelessWidget {
  final GoodsItem item;
  final String folderName;
  final AppState appState;
  final String Function(DateTime?) formatDate;
  final String Function(int?, String, AppState) formatPrice;
  final String Function(GoodsItem, AppState) priceCompareText;

  const _GoodsDetailPage({
    required this.item,
    required this.folderName,
    required this.appState,
    required this.formatDate,
    required this.formatPrice,
    required this.priceCompareText,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 56),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              children: [
                _GoodsImageCarousel(item: item),
                const SizedBox(height: 20),
                _SectionCard(
                  children: [
                    _InfoRow(
                        label: context.l10n.goodsNameLabel,
                        value: appState.localizedGoodsName(
                            item, context.l10n.localeName)),
                    _InfoRow(
                      label: context.l10n.goodsSeriesLabel,
                      value: item.seriesName.isEmpty ? '-' : item.seriesName,
                    ),
                    _InfoRow(
                        label: context.l10n.goodsCategoryLabel,
                        value: goodsCategoryLabel(item.category, context.l10n)),
                    _InfoRow(
                        label: context.l10n.folderCountLabel,
                        value: folderName),
                    _InfoRow(
                        label: context.l10n.goodsStatusLabel,
                        value: goodsStatusLabel(item, context.l10n)),
                    _InfoRow(
                        label: context.l10n.goodsQuantityLabel,
                        value: '${item.quantity}'),
                  ],
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  children: [
                    _InfoRow(
                      label: context.l10n.goodsListPrice,
                      value: formatPrice(
                        item.officialPrice,
                        item.effectiveOfficialPriceCurrencyCode,
                        appState,
                      ),
                    ),
                    _InfoRow(
                      label: context.l10n.goodsPaidPrice,
                      value: formatPrice(
                        item.paidPrice,
                        item.priceCurrencyCode,
                        appState,
                      ),
                    ),
                    _InfoRow(
                      label: context.l10n.goodsPriceCompare,
                      value: priceCompareText(item, appState),
                    ),
                    _InfoRow(
                      label: context.l10n.goodsPurchaseDateLabel,
                      value: formatDate(item.purchaseDate),
                    ),
                    _InfoRow(
                      label: context.l10n.goodsMaker,
                      value: item.companyName ?? '-',
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  children: [
                    _InfoRow(
                        label: context.l10n.goodsMemo,
                        value: goodsMemoLabel(item.memo, context.l10n)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _GoodsImageCarousel extends StatefulWidget {
  final GoodsItem item;

  const _GoodsImageCarousel({required this.item});

  @override
  State<_GoodsImageCarousel> createState() => _GoodsImageCarouselState();
}

class _GoodsImageCarouselState extends State<_GoodsImageCarousel> {
  late final PageController _pageController;
  Timer? _autoSlideTimer;
  int _currentPage = 0;

  List<Uint8List> get _images => widget.item.imageBytesList;

  bool get _hasRemoteImage =>
      (widget.item.imageUrl?.trim().isNotEmpty ?? false);

  int get _imageCount => _images.length + (_hasRemoteImage ? 1 : 0);

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _restartAutoSlide();
  }

  @override
  void didUpdateWidget(covariant _GoodsImageCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.id != widget.item.id ||
        oldWidget.item.imageBytesList.length !=
            widget.item.imageBytesList.length ||
        oldWidget.item.imageUrl != widget.item.imageUrl) {
      _currentPage = 0;
      _pageController.jumpToPage(0);
      _restartAutoSlide();
    }
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _restartAutoSlide() {
    _autoSlideTimer?.cancel();
    if (_imageCount < 2) return;
    _autoSlideTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted || !_pageController.hasClients) return;
      final nextPage = (_currentPage + 1) % _imageCount;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(22),
      ),
      clipBehavior: Clip.antiAlias,
      child: _imageCount == 0
          ? GoodsItemImage(
              item: widget.item,
              placeholderIconSize: 56,
            )
          : Stack(
              alignment: Alignment.bottomCenter,
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: _imageCount,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    if (index >= _images.length) {
                      return GoodsItemImage(
                        item: widget.item.copyWith(imageBytesList: const []),
                      );
                    }
                    return Image.memory(
                      _images[index],
                      fit: BoxFit.cover,
                    );
                  },
                ),
                if (_imageCount > 1)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.28),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(_imageCount, (index) {
                            final selected = index == _currentPage;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              width: selected ? 16 : 6,
                              height: 6,
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              decoration: BoxDecoration(
                                color: selected
                                    ? Colors.white
                                    : Colors.white.withValues(alpha: 0.45),
                                borderRadius: BorderRadius.circular(999),
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final List<Widget> children;

  const _SectionCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        children: children,
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.grey.shade700,
                  ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
