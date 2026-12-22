import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../data/board_posts.dart';
import '../l10n/app_strings.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/goods_item.dart';
import '../models/home_profile.dart';
import '../state/app_state.dart';
import '../widgets/deokive_header_title.dart';
import '../widgets/home_collection.dart';
import 'avatar_editor_screen.dart';
import 'badge_screen.dart';
import 'board_screen.dart';
import 'catalog_database_screen.dart';
import 'goods_detail_screen.dart';
import 'raid_screen.dart';
import 'stats_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _editing = false;
  final _banners = PageController(viewportFraction: .93);
  int _bannerIndex = 0;

  @override
  void dispose() {
    _banners.dispose();
    super.dispose();
  }

  void _open(Widget screen) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  Future<void> _selectSlot(AppState app, int slot) async {
    final selection = await _homeSheet<_SlotSelection>(
      context,
      _ShowcasePicker(app: app, selectedId: app.homeProfile.slots[slot]),
    );
    if (mounted && selection != null) {
      app.assignShowcaseSlot(slot, selection.goodsId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    final l = AppStrings.translations(context);
    final app = context.watch<AppState>();
    final available = {for (final item in app.showcaseGoods) item.id: item};
    final items = [for (final id in app.homeProfile.slots) available[id]];
    final genres = _genres(available.values);
    final genre = app.homeProfile.favoriteGenre ?? genres.firstOrNull;
    final number = MaterialLocalizations.of(context).formatDecimal;
    final points = '${number(app.collectionPoints)} P';

    return Scaffold(
      backgroundColor: p.background,
      appBar: deokiveAppBar(actions: [
        Tooltip(
          message: l.homeCustomizeProfile,
          child: HomeTap(
            onTap: () => _homeSheet<void>(context, const _ProfileStyles()),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: p.accent.withValues(alpha: .2),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Text(points,
                  style: TextStyle(color: p.text, fontWeight: FontWeight.w800)),
            ),
          ),
        ),
        const SizedBox(width: 4),
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 9),
          child: Tooltip(
            message: l.homeShareProfile,
            child: HomeTap(
              onTap: () => _homeSheet<void>(
                context,
                _SharePreview(app: app, items: items, genre: genre),
              ),
              child: Padding(
                padding: const EdgeInsets.all(11),
                child: Icon(Icons.ios_share_rounded, color: p.text, size: 21),
              ),
            ),
          ),
        ),
      ]),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          HomeProfileCard(
            app: app,
            genre: genre,
            onAvatar: () => _open(const AvatarEditorScreen()),
            onBadges: () => _open(const BadgeScreen()),
            onEmptyBadge: (slot) => showOwnedBadgePicker(context, app, slot),
            onCustomize: () =>
                _homeSheet<void>(context, const _ProfileStyles()),
          ),
          const SizedBox(height: 17),
          Row(
            children: [
              Expanded(
                child: Text(l.homeDisplayCase,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: p.text,
                          fontWeight: FontWeight.w800,
                        )),
              ),
              HomeTap(
                onTap: () => setState(() => _editing = !_editing),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 9),
                  child: Text(_editing ? l.homeShowcaseDone : l.homeDecorate,
                      style: TextStyle(
                          color: Color.lerp(p.primary, p.text, .46),
                          fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
          if (_editing)
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Text(l.homeShowcaseHint,
                  style: TextStyle(
                      color: p.text.withValues(alpha: .55), fontSize: 12)),
            ),
          const SizedBox(height: 4),
          HomeBento(
            slots: items,
            editing: _editing,
            onEdit: () => setState(() => _editing = true),
            onSwap: app.swapShowcaseSlots,
            onSlot: (slot) {
              final item = items[slot];
              if (_editing || item == null) {
                _selectSlot(app, slot);
              } else {
                _open(GoodsDetailScreen(item: item));
              }
            },
          ),
          const SizedBox(height: 24),
          Text(l.homeSectionBanner,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          SizedBox(
            height: 114,
            child: PageView(
              controller: _banners,
              onPageChanged: (index) => setState(() => _bannerIndex = index),
              children: [
                _HomeShortcut(
                  title: l.homeCustomizeProfile,
                  icon: Icons.auto_awesome_rounded,
                  onTap: () =>
                      _homeSheet<void>(context, const _ProfileStyles()),
                ),
                _HomeShortcut(
                  title: l.informationBoard,
                  icon: Icons.article_outlined,
                  onTap: () => _open(const InformationScreen()),
                ),
                _HomeShortcut(
                  title: l.raidTab,
                  icon: Icons.explore_outlined,
                  onTap: () => _open(const RaidScreen()),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var index = 0; index < 3; index++)
                IconButton(
                  tooltip: MaterialLocalizations.of(context)
                      .tabLabel(tabIndex: index + 1, tabCount: 3),
                  onPressed: () => _banners.animateToPage(index,
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOut),
                  icon: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: _bannerIndex == index ? 18 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: _bannerIndex == index
                          ? p.primary
                          : p.text.withValues(alpha: .2),
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                ),
            ],
          ),
          Text(l.homeSectionNews,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          _HomeShortcut(
            title: l.homeSectionNotice,
            icon: Icons.campaign_outlined,
            onTap: () => _open(
                const InformationScreen(initialCategory: BoardPostTag.notice)),
          ),
          const SizedBox(height: 8),
          _HomeShortcut(
            title: l.homeSectionGoodsNews,
            icon: Icons.newspaper_outlined,
            onTap: () => _open(const InformationScreen()),
          ),
          const SizedBox(height: 8),
          _HomeShortcut(
            title: l.homeSectionEvent,
            icon: Icons.event_note_outlined,
            onTap: () => _open(const RaidScreen()),
          ),
          const SizedBox(height: 16),
          _CatalogPanel(onOpen: () => _open(const CatalogDatabaseScreen())),
          const SizedBox(height: 8),
          HomeTap(
            onTap: () => _open(const StatsScreen()),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(Icons.bar_chart_rounded, color: p.text, size: 20),
                  const SizedBox(width: 9),
                  Expanded(
                      child: Text(l.homeOpenStats,
                          style: TextStyle(color: p.text))),
                  Icon(Icons.chevron_right_rounded,
                      color: p.text.withValues(alpha: .55)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeShortcut extends StatelessWidget {
  const _HomeShortcut(
      {required this.title, required this.icon, required this.onTap});

  final String title;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    return HomeTap(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: p.softSurface,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            CircleAvatar(
                backgroundColor: p.background,
                foregroundColor: p.text,
                child: Icon(icon)),
            const SizedBox(width: 10),
            Expanded(
                child: Text(title,
                    style:
                        TextStyle(color: p.text, fontWeight: FontWeight.w800))),
            Icon(Icons.chevron_right_rounded,
                color: p.text.withValues(alpha: .55)),
          ],
        ),
      ),
    );
  }
}

List<String> _genres(Iterable<GoodsItem> goods) {
  final counts = <String, int>{};
  for (final item in goods) {
    final name = item.category.trim();
    if (name.isNotEmpty) {
      counts.update(name, (count) => count + 1, ifAbsent: () => 1);
    }
  }
  final genres = counts.keys.toList()
    ..sort((a, b) {
      final order = counts[b]!.compareTo(counts[a]!);
      return order != 0 ? order : a.compareTo(b);
    });
  return genres;
}

Future<T?> _homeSheet<T>(BuildContext context, Widget content) {
  final p = homePalette(context);
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: p.softSurface,
    barrierColor: p.text.withValues(alpha: .36),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (context) => SafeArea(
      top: false,
      child: Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: content,
      ),
    ),
  );
}

class _CatalogPanel extends StatelessWidget {
  const _CatalogPanel({required this.onOpen});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    final l = AppStrings.translations(context);
    final card = Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
          color: p.softSurface, borderRadius: BorderRadius.circular(22)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.homeCatalog,
              style: TextStyle(
                  color: p.text, fontWeight: FontWeight.w800, fontSize: 16)),
          const SizedBox(height: 3),
          Text(l.homeCatalogHint,
              style: TextStyle(color: p.text.withValues(alpha: .55))),
          const SizedBox(height: 9),
          _HomeAction(label: l.homeOpenCatalog, onTap: onOpen, spring: false),
        ],
      ),
    );
    return HomeTap(onTap: onOpen, child: card);
  }
}

class _HomeLogo extends StatelessWidget {
  const _HomeLogo({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'lib/logo.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => Icon(
        Icons.inventory_2_outlined,
        size: size,
        color: homePalette(context).primary,
      ),
    );
  }
}

class _HomeAction extends StatelessWidget {
  const _HomeAction(
      {super.key,
      required this.label,
      required this.onTap,
      this.icon,
      this.spring = true});

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool spring;

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    final style = FilledButton.styleFrom(
      backgroundColor: p.primary.withValues(alpha: .22),
      foregroundColor: p.text,
      disabledBackgroundColor: p.text.withValues(alpha: .06),
      disabledForegroundColor: p.text.withValues(alpha: .55),
      overlayColor: p.primary.withValues(alpha: .08),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
    );
    return HomeSpring(
      enabled: spring && onTap != null,
      child: icon == null
          ? FilledButton(onPressed: onTap, style: style, child: Text(label))
          : FilledButton.icon(
              onPressed: onTap,
              style: style,
              icon: Icon(icon),
              label: Text(label)),
    );
  }
}

class _SlotSelection {
  const _SlotSelection(this.goodsId);

  final String? goodsId;
}

class _ShowcasePicker extends StatefulWidget {
  const _ShowcasePicker({required this.app, required this.selectedId});

  final AppState app;
  final String? selectedId;

  @override
  State<_ShowcasePicker> createState() => _ShowcasePickerState();
}

class _ShowcasePickerState extends State<_ShowcasePicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    final l = AppStrings.translations(context);
    final results = widget.app.showcaseGoods
        .where((good) => [
              good.name,
              good.seriesName,
              good.characterName,
              good.category,
            ].any((value) => value.toLowerCase().contains(_query)))
        .toList();
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(22),
      borderSide: BorderSide(color: p.text.withValues(alpha: .18)),
    );
    return FractionallySizedBox(
      heightFactor: .79,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SheetHeading(l.homeChooseGood),
            TextField(
              onChanged: (query) =>
                  setState(() => _query = query.trim().toLowerCase()),
              style: TextStyle(color: p.text),
              cursorColor: p.primary,
              decoration: InputDecoration(
                hintText: l.homeGoodSearch,
                hintStyle: TextStyle(color: p.text.withValues(alpha: .55)),
                prefixIcon: Icon(Icons.search_rounded,
                    color: p.text.withValues(alpha: .55)),
                filled: true,
                fillColor: p.background,
                border: border,
                enabledBorder: border,
                focusedBorder:
                    border.copyWith(borderSide: BorderSide(color: p.primary)),
              ),
            ),
            const SizedBox(height: 7),
            if (widget.selectedId != null)
              _HomeAction(
                  label: l.homeUnslot,
                  onTap: () =>
                      Navigator.pop(context, const _SlotSelection(null))),
            Expanded(
              child: results.isEmpty
                  ? Center(
                      child: Text(l.homeNoGoods,
                          style:
                              TextStyle(color: p.text.withValues(alpha: .55))))
                  : ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final good = results[index];
                        final selected = good.id == widget.selectedId;
                        return HomeTap(
                          onTap: () =>
                              Navigator.pop(context, _SlotSelection(good.id)),
                          child: ListTile(
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 4),
                            leading: SizedBox.square(
                              dimension: 44,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: ColoredBox(
                                    color: p.background,
                                    child: HomeGoodsPhoto(item: good)),
                              ),
                            ),
                            title: Text(good.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: p.text,
                                    fontWeight: FontWeight.w700)),
                            subtitle: Text(
                                good.seriesName.isNotEmpty
                                    ? good.seriesName
                                    : good.category,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: p.text.withValues(alpha: .55))),
                            trailing: selected
                                ? Icon(Icons.check_rounded, color: p.primary)
                                : null,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetHeading extends StatelessWidget {
  const _SheetHeading(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
              child: Text(label,
                  style: TextStyle(
                      color: p.text,
                      fontSize: 19,
                      fontWeight: FontWeight.w800))),
          Tooltip(
            message: AppStrings.translations(context).close,
            child: HomeTap(
              onTap: () => Navigator.pop(context),
              child: Padding(
                padding: const EdgeInsets.all(9),
                child: Icon(Icons.close_rounded, color: p.text),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _cosmeticLabel(AppLocalizations l, HomeCosmetic option) =>
    switch (option) {
      HomeCosmetic.ripple => l.homeCosmeticRipple,
      HomeCosmetic.aurora => l.homeCosmeticAurora,
      HomeCosmetic.halo => l.homeCosmeticHalo,
      HomeCosmetic.doubleRing => l.homeCosmeticDoubleRing,
    };

class _ProfileStyles extends StatelessWidget {
  const _ProfileStyles();

  Future<void> _choose(
      BuildContext context, AppState app, HomeCosmetic option) async {
    if (app.homeProfile.unlocked.contains(option)) {
      app.applyHomeCosmetic(option, skinSlot: option.isSkin);
      return;
    }
    final l = AppStrings.translations(context);
    final p = homePalette(context);
    final points = MaterialLocalizations.of(context).formatDecimal(option.cost);
    final accepted = await showDialog<bool>(
      context: context,
      barrierColor: p.text.withValues(alpha: .36),
      builder: (context) => AlertDialog(
        backgroundColor: p.softSurface,
        surfaceTintColor: p.softSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: Text(l.homeUnlockConfirm, style: TextStyle(color: p.text)),
        content: Text('${_cosmeticLabel(l, option)} · $points P',
            style: TextStyle(color: p.text)),
        actions: [
          _HomeAction(
              label: l.cancel, onTap: () => Navigator.pop(context, false)),
          _HomeAction(
              label: l.confirm, onTap: () => Navigator.pop(context, true)),
        ],
      ),
    );
    if (context.mounted && accepted == true) {
      app.applyHomeCosmetic(option, skinSlot: option.isSkin);
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final l = AppStrings.translations(context);
    final p = homePalette(context);
    final number = MaterialLocalizations.of(context).formatDecimal;
    final updated = app.homeProfile;
    final points = app.collectionPoints;
    final genres = _genres(app.showcaseGoods);

    Widget section(bool skin) {
      final active = skin ? updated.skin : updated.frame;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(skin ? l.homeProfileSkin : l.homeAvatarFrame,
              style: TextStyle(color: p.text, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          for (final option in <HomeCosmetic?>[
            null,
            ...HomeCosmetic.values.where((option) => option.isSkin == skin)
          ])
            HomeTap(
              onTap: option == null
                  ? () => app.applyHomeCosmetic(null, skinSlot: skin)
                  : updated.unlocked.contains(option) || points >= option.cost
                      ? () => _choose(context, app, option)
                      : null,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                leading: Icon(
                    skin ? Icons.gradient_rounded : Icons.circle_outlined,
                    color: active == option ? p.primary : p.accent),
                title: Text(
                    option == null
                        ? l.homeCosmeticDefault
                        : _cosmeticLabel(l, option),
                    style: TextStyle(color: p.text)),
                trailing: Text(
                  active == option
                      ? l.homeCosmeticApplied
                      : option == null || updated.unlocked.contains(option)
                          ? l.homeCosmeticOwned
                          : '${number(option.cost)} P',
                  style: TextStyle(color: p.text.withValues(alpha: .55)),
                ),
              ),
            ),
        ],
      );
    }

    return FractionallySizedBox(
      heightFactor: .84,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SheetHeading(l.homeCustomizeProfile),
          Text('${number(points)} P',
              style: TextStyle(color: p.text, fontWeight: FontWeight.w800)),
          const SizedBox(height: 14),
          section(true),
          const SizedBox(height: 12),
          section(false),
          if (genres.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(l.homeFavoriteGenre,
                style: TextStyle(color: p.text, fontWeight: FontWeight.w800)),
            const SizedBox(height: 7),
            Wrap(
              spacing: 6,
              runSpacing: 5,
              children: [
                for (final genre in <String?>[null, ...genres])
                  HomeSpring(
                    child: ChoiceChip(
                      label: Text(genre ?? l.homeAutoGenre),
                      labelStyle: TextStyle(color: p.text),
                      selected: updated.favoriteGenre == genre,
                      showCheckmark: false,
                      backgroundColor: p.background,
                      selectedColor: p.primary.withValues(alpha: .26),
                      side: BorderSide(color: p.text.withValues(alpha: .1)),
                      onSelected: (_) => app.setFavoriteGenre(genre),
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          _HomeAction(
            label: l.homeBadgeShowcase,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const BadgeScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class _SharePreview extends StatefulWidget {
  const _SharePreview(
      {required this.app, required this.items, required this.genre});

  final AppState app;
  final List<GoodsItem?> items;
  final String? genre;

  @override
  State<_SharePreview> createState() => _SharePreviewState();
}

class _SharePreviewState extends State<_SharePreview> {
  final _captureKey = GlobalKey();
  final _shareKey = GlobalKey();
  Uint8List? _png;
  bool _scheduled = false;
  bool _failed = false;
  bool _sharing = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_scheduled) return;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) => _prepare());
  }

  Future<void> _prepare() async {
    if (!mounted) return;
    try {
      final images = [
        homeAvatarImage(widget.app),
        const AssetImage('lib/logo.png'),
        for (final good in widget.items.whereType<GoodsItem>())
          homeGoodsImage(good),
      ];
      await Future.wait(images.whereType<ImageProvider<Object>>().map(
            (image) => precacheImage(image, context, onError: (_, __) {}),
          )).timeout(const Duration(seconds: 4), onTimeout: () => []);
      if (!mounted) return;
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
      final boundary = _captureKey.currentContext?.findRenderObject();
      if (boundary is! RenderRepaintBoundary) {
        throw StateError('Preview unavailable');
      }
      final image = await boundary.toImage(pixelRatio: 3);
      try {
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        if (data == null) throw StateError('PNG unavailable');
        if (mounted) {
          setState(() => _png =
              data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
        }
      } finally {
        image.dispose();
      }
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _share() async {
    final data = _png;
    if (data == null || _sharing) return;
    setState(() => _sharing = true);
    try {
      final box = _shareKey.currentContext?.findRenderObject();
      await Share.shareXFiles(
        [
          XFile.fromData(data,
              name: 'duckchive-profile.png', mimeType: 'image/png')
        ],
        fileNameOverrides: const ['duckchive-profile.png'],
        sharePositionOrigin:
            box is RenderBox ? box.localToGlobal(Offset.zero) & box.size : null,
      );
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final p = homePalette(context);
    return FractionallySizedBox(
      heightFactor: .87,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 13, 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SheetHeading(l.homeShareProfile),
            Expanded(
              child: SingleChildScrollView(
                child: RepaintBoundary(
                  key: _captureKey,
                  child: ColoredBox(
                    color: p.background,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Center(child: _HomeLogo(size: 30)),
                          const SizedBox(height: 10),
                          HomeProfileCard(app: widget.app, genre: widget.genre),
                          const SizedBox(height: 10),
                          HomeBento(slots: widget.items),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            if (_failed)
              Text(l.homeShareError,
                  style: TextStyle(color: p.text.withValues(alpha: .55))),
            _HomeAction(
              key: _shareKey,
              label: l.homeShareImage,
              icon: Icons.ios_share_rounded,
              onTap: _png == null || _sharing ? null : _share,
            ),
          ],
        ),
      ),
    );
  }
}
