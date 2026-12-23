import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:provider/provider.dart';

import '../l10n/app_strings.dart';
import '../l10n/badge_labels.dart';
import '../models/goods_item.dart';
import '../models/home_profile.dart';
import '../state/app_state.dart';
import '../theme/deokive_palette.dart';
import 'deokive_avatar.dart';
import 'showcase_background.dart';

DeokivePalette homePalette(BuildContext context) =>
    Theme.of(context).extension<DeokivePalette>()!;

ImageProvider<Object>? homeGoodsImage(GoodsItem item) {
  final bytes = item.imageBytes;
  if (bytes != null && bytes.isNotEmpty) return MemoryImage(bytes);
  final reference = (item.imageUrl?.trim() ?? '')
      .replaceAll('&amp;', '&')
      .replaceFirst(RegExp(r'^//'), 'https://');
  final assetPath = reference.replaceFirst(RegExp(r'^/+'), '');
  if (assetPath.startsWith('assets/')) return AssetImage(assetPath);
  final url = Uri.tryParse(reference);
  if (url == null ||
      !{'https', 'http'}.contains(url.scheme) ||
      url.host.isEmpty) {
    return null;
  }
  return NetworkImage(url.toString());
}

ImageProvider<Object>? homeAvatarImage(AppState app) {
  final bytes = app.profileImageBytes;
  if (bytes != null && bytes.isNotEmpty) return MemoryImage(bytes);
  final url = Uri.tryParse(app.profileImageUrl ?? '');
  return url?.scheme == 'https' && url!.host.isNotEmpty
      ? NetworkImage(url.toString())
      : null;
}

/// Press feedback without painting a ripple over the artwork.
class HomeSpring extends StatefulWidget {
  const HomeSpring({super.key, required this.child, this.enabled = true});

  final Widget child;
  final bool enabled;

  @override
  State<HomeSpring> createState() => _HomeSpringState();
}

class _HomeSpringState extends State<HomeSpring>
    with SingleTickerProviderStateMixin {
  late final _scale = AnimationController.unbounded(vsync: this, value: 1);
  static const _spring =
      SpringDescription(mass: 1, stiffness: 500, damping: 27);

  void _settle(double target) {
    if (!mounted ||
        !widget.enabled ||
        MediaQuery.disableAnimationsOf(context)) {
      return;
    }
    _scale.animateWith(SpringSimulation(
      _spring,
      _scale.value,
      target,
      _scale.velocity,
    ));
  }

  @override
  void dispose() {
    _scale.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Listener(
        onPointerDown: (_) => _settle(.96),
        onPointerUp: (_) => _settle(1),
        onPointerCancel: (_) => _settle(1),
        child: AnimatedBuilder(
          animation: _scale,
          builder: (context, child) =>
              Transform.scale(scale: _scale.value, child: child),
          child: widget.child,
        ),
      );
}

class HomeTap extends StatelessWidget {
  const HomeTap({
    super.key,
    required this.child,
    required this.onTap,
    this.onLongPress,
    this.radius = 22,
    this.spring = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double radius;
  final bool spring;

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    final shape = BorderRadius.circular(radius);
    return HomeSpring(
      enabled: spring && (onTap != null || onLongPress != null),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: shape,
        child: InkWell(
          borderRadius: shape,
          splashColor: p.primary.withValues(alpha: 0),
          highlightColor: p.primary.withValues(alpha: 0),
          hoverColor: p.primary.withValues(alpha: .07),
          focusColor: p.primary.withValues(alpha: .15),
          onTap: onTap,
          onLongPress: onLongPress,
          child: child,
        ),
      ),
    );
  }
}

class HomeProfileCard extends StatelessWidget {
  const HomeProfileCard({
    super.key,
    required this.app,
    this.onAvatar,
    this.onCustomize,
    this.onBadges,
    this.onEmptyBadge,
  });

  final AppState app;
  final VoidCallback? onAvatar;
  final VoidCallback? onCustomize;
  final VoidCallback? onBadges;
  final ValueChanged<int>? onEmptyBadge;

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    final l = AppStrings.translations(context);
    final profile = app.homeProfile;
    final theme = Theme.of(context);
    final badges = app.equippedBadgeSlots;
    final badgeBackground =
        app.effectiveShowcaseBgTier(app.totalUnlockedBadgeLevel);
    final decoration = switch (profile.skin) {
      HomeCosmetic.ripple => RadialGradient(
          center: const Alignment(-.96, -.9),
          radius: 1.25,
          colors: [p.accent.withValues(alpha: .23), p.softSurface],
        ),
      HomeCosmetic.aurora => LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.alphaBlend(p.primary.withValues(alpha: .16), p.softSurface),
            p.softSurface,
            Color.alphaBlend(p.accent.withValues(alpha: .23), p.softSurface),
          ],
        ),
      _ => null,
    };
    final metrics = MaterialLocalizations.of(context);
    final card = DecoratedBox(
      decoration: BoxDecoration(
        color: p.softSurface,
        gradient: decoration ??
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [p.background, p.softSurface],
            ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: p.primary.withValues(alpha: .42)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LayoutBuilder(
              builder: (context, constraints) => Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: math.min(178.0, constraints.maxWidth / 2),
                    child: HomeTap(onTap: onAvatar, child: _Avatar(app: app)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (onCustomize != null)
                          Align(
                            alignment: AlignmentDirectional.topEnd,
                            child: IconButton(
                              tooltip: l.homeCustomizeProfile,
                              onPressed: onCustomize,
                              icon: Icon(Icons.tune_rounded,
                                  size: 20, color: p.text),
                            ),
                          ),
                        _ProfilePill(
                          label:
                              'Lv.${metrics.formatDecimal(app.totalUnlockedBadgeLevel)}',
                          icon: Icons.workspace_premium_outlined,
                        ),
                        const SizedBox(height: 8),
                        Text(app.currentDisplayName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleLarge?.copyWith(
                                color: p.text, fontWeight: FontWeight.w800)),
                        if (app.tag.isNotEmpty && app.tag != '@guest')
                          Text(app.tag,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                  color: p.text.withValues(alpha: .55))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              decoration: BoxDecoration(
                color: p.background.withValues(alpha: .58),
                borderRadius: BorderRadius.circular(22),
              ),
              padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      child: _ProfileMetric(l.homeCollected,
                          metrics.formatDecimal(app.collectedGoodsCount))),
                  Expanded(
                      child: _ProfileMetric(l.homeFolderCount,
                          metrics.formatDecimal(app.collectionFolderCount))),
                  Expanded(
                      child: _ProfileMetric(l.homeBadgeCount,
                          metrics.formatDecimal(app.totalUnlockedBadgeCount))),
                ],
              ),
            ),
            const SizedBox(height: 12),
            HomeTap(
              onTap: onBadges,
              spring: onCustomize == null,
              child: BadgeShowcaseBackground(
                tier: badgeBackground,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: p.accent.withValues(alpha: .32)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                              child: Text(l.homeBadgeShowcase,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                      color: p.text,
                                      fontWeight: FontWeight.w800))),
                          if (onBadges != null)
                            Icon(Icons.chevron_right, color: p.text, size: 18),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          for (final (i, badge) in badges.indexed) ...[
                            if (i > 0) const SizedBox(width: 6),
                            Expanded(
                              key: ValueKey('home-badge-slot-$i'),
                              child: Container(
                                height: 52,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 4),
                                decoration: BoxDecoration(
                                  color: badge != null
                                      ? p.accent.withValues(alpha: .17)
                                      : p.background.withValues(
                                          alpha: badgeBackground < 0 ? 1 : .72),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: badge != null
                                    ? Tooltip(
                                        message: badge.titleFor(l),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(badge.icon,
                                                color: p.text, size: 17),
                                            const SizedBox(height: 3),
                                            Flexible(
                                                child: Text(
                                              badge.titleFor(l),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: theme.textTheme.labelSmall
                                                  ?.copyWith(color: p.text),
                                            )),
                                          ],
                                        ),
                                      )
                                    : Tooltip(
                                        message: l.badgeEmptySlot,
                                        child: HomeTap(
                                          radius: 10,
                                          onTap: onEmptyBadge == null
                                              ? null
                                              : () => onEmptyBadge!(i),
                                          child: Icon(
                                              onEmptyBadge == null
                                                  ? Icons
                                                      .workspace_premium_outlined
                                                  : Icons.add_rounded,
                                              size: 18,
                                              color: p.text
                                                  .withValues(alpha: .48)),
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    return card;
  }
}

class _ProfilePill extends StatelessWidget {
  const _ProfilePill({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: p.accent.withValues(alpha: .17),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: p.text, size: 12),
          const SizedBox(width: 4),
          Flexible(
            child: Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: p.text)),
          ),
        ],
      ),
    );
  }
}

class _ProfileMetric extends StatelessWidget {
  const _ProfileMetric(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.titleLarge?.copyWith(
              color: Color.lerp(p.primary, p.text, .43),
              fontWeight: FontWeight.w900,
            )),
        Text(label,
            maxLines: 2,
            textAlign: TextAlign.center,
            style: text.labelSmall
                ?.copyWith(color: p.text.withValues(alpha: .55))),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.app});

  final AppState app;

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    final frame = app.homeProfile.frame;
    final isDouble = frame == HomeCosmetic.doubleRing;
    final photo = app.avatarBodyType >= 0 ? null : homeAvatarImage(app);
    final shape = BorderRadius.circular(22);
    return Container(
      height: 202,
      padding: EdgeInsets.all(frame == null ? 4 : 5),
      decoration: BoxDecoration(
        color: p.background,
        borderRadius: shape,
        border: Border.all(
          color: p.accent.withValues(alpha: frame == null ? .2 : .92),
          width: frame == null ? 1 : 2,
        ),
        boxShadow: frame == HomeCosmetic.halo
            ? [
                BoxShadow(
                    color: p.accent.withValues(alpha: .50), blurRadius: 13)
              ]
            : null,
      ),
      child: Container(
        padding: EdgeInsets.all(isDouble ? 3 : 0),
        decoration: isDouble
            ? BoxDecoration(
                borderRadius: shape, border: Border.all(color: p.accent))
            : null,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(17),
          child: photo == null
              ? _AvatarArtwork(app)
              : Image(
                  image: photo,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _AvatarArtwork(app)),
        ),
      ),
    );
  }
}

class _AvatarArtwork extends StatelessWidget {
  const _AvatarArtwork(this.app);

  final AppState app;

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    if (app.avatarBodyType < 0 && app.avatarBackgroundType < 0) {
      return Icon(Icons.person_outline_rounded,
          size: 32, color: p.text.withValues(alpha: .55));
    }
    return DeokiveAvatar(
      palette: p,
      padding: EdgeInsets.zero,
      bodyType: app.avatarBodyType,
      backgroundType: app.avatarBackgroundType,
      hairStyle: app.avatarHairStyle,
      hairColorIndex: app.avatarHairColorIndex,
      accentColorIndex: app.avatarAccentColorIndex,
      outfitColorIndex: app.avatarOutfitColorIndex,
      skinToneIndex: app.avatarSkinToneIndex,
      hasHat: app.avatarHasHat,
      hasCape: app.avatarHasCape,
      hasHandheld: app.avatarHasHandheld,
      hasBackRibbon: app.avatarHasBackRibbon,
    );
  }
}

class HomeGoodsPhoto extends StatelessWidget {
  const HomeGoodsPhoto(
      {super.key, required this.item, this.fit = BoxFit.cover});

  final GoodsItem? item;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    final provider = item == null ? null : homeGoodsImage(item!);
    final placeholder = Center(
      child: Icon(
          item == null ? Icons.add_rounded : Icons.shopping_bag_outlined,
          color: p.text.withValues(alpha: .38),
          size: 28),
    );
    return provider == null
        ? placeholder
        : Image(
            image: provider,
            fit: fit,
            errorBuilder: (_, __, ___) => placeholder);
  }
}

class HomeBento extends StatefulWidget {
  const HomeBento({
    super.key,
    required this.slots,
    this.editing = false,
    this.onSlot,
    this.onEdit,
    this.onSwap,
  });

  final List<GoodsItem?> slots;
  final bool editing;
  final ValueChanged<int>? onSlot;
  final VoidCallback? onEdit;
  final void Function(int, int)? onSwap;

  @override
  State<HomeBento> createState() => _HomeBentoState();
}

class _HomeBentoState extends State<HomeBento>
    with SingleTickerProviderStateMixin {
  late final _wiggle = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 180),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateWiggle();
  }

  @override
  void didUpdateWidget(HomeBento oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.editing != oldWidget.editing) _updateWiggle();
  }

  void _updateWiggle() {
    if (widget.editing && !MediaQuery.disableAnimationsOf(context)) {
      if (!_wiggle.isAnimating) _wiggle.repeat(reverse: true);
    } else {
      _wiggle.stop();
    }
  }

  @override
  void dispose() {
    _wiggle.dispose();
    super.dispose();
  }

  Widget _slot(int index) {
    final item = widget.slots[index];
    final p = homePalette(context);
    Widget tile(bool hover) => _BentoTile(
          key: ValueKey(index),
          item: item,
          large: false,
          highlighted: hover,
          onTap: widget.onSlot == null ? null : () => widget.onSlot!(index),
          onLongPress: widget.editing ? null : widget.onEdit,
          showTilt: widget.onSlot != null && !widget.editing,
        );
    if (!widget.editing || widget.onSwap == null) return tile(false);
    return DragTarget<int>(
      onWillAcceptWithDetails: (details) => details.data != index,
      onAcceptWithDetails: (details) => widget.onSwap!(details.data, index),
      builder: (context, candidates, rejects) => AnimatedBuilder(
        animation: _wiggle,
        builder: (context, child) => Transform.rotate(
          angle: _wiggle.isAnimating
              ? (_wiggle.value - .5) * (index.isEven ? .033 : -.033)
              : 0,
          child: child,
        ),
        child: LongPressDraggable<int>(
          data: index,
          maxSimultaneousDrags: item == null ? 0 : 1,
          feedback: Material(
            type: MaterialType.transparency,
            child: SizedBox(
              width: 90,
              height: 90,
              child: _BentoTile(item: item, large: false, highlighted: true),
            ),
          ),
          childWhenDragging: DecoratedBox(
            decoration: BoxDecoration(
              color: p.softSurface.withValues(alpha: .55),
              borderRadius: BorderRadius.circular(22),
            ),
          ),
          child: tile(candidates.isNotEmpty),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: p.accent.withValues(alpha: .38), width: 2),
        color: Color.alphaBlend(p.accent.withValues(alpha: .10), p.background),
      ),
      child: GridView.builder(
        primary: false,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemCount: widget.slots.length,
        itemBuilder: (_, index) => _slot(index),
      ),
    );
  }
}

class _BentoTile extends StatefulWidget {
  const _BentoTile({
    super.key,
    required this.item,
    required this.large,
    this.highlighted = false,
    this.showTilt = false,
    this.onTap,
    this.onLongPress,
  });

  final GoodsItem? item;
  final bool large;
  final bool highlighted;
  final bool showTilt;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  State<_BentoTile> createState() => _BentoTileState();
}

class _BentoTileState extends State<_BentoTile> {
  Offset _angle = Offset.zero;
  bool _tracking = false;

  void _track(Offset local, BoxConstraints constraints) {
    if (!mounted ||
        !widget.showTilt ||
        widget.item == null ||
        MediaQuery.disableAnimationsOf(context)) {
      return;
    }
    final x = (local.dx / constraints.maxWidth * 2 - 1).clamp(-1.0, 1.0);
    final y = (local.dy / constraints.maxHeight * 2 - 1).clamp(-1.0, 1.0);
    setState(() {
      _tracking = true;
      _angle = Offset(x, y);
    });
  }

  void _reset() {
    if (!mounted || !_tracking) return;
    setState(() {
      _tracking = false;
      _angle = Offset.zero;
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = homePalette(context);
    final item = widget.item;
    final title = item == null
        ? null
        : context
            .read<AppState>()
            .localizedGoodsName(item, context.l10n.localeName);
    return LayoutBuilder(
      builder: (context, constraints) => Listener(
        onPointerDown: (event) => _track(event.localPosition, constraints),
        onPointerMove: (event) => _track(event.localPosition, constraints),
        onPointerUp: (_) => _reset(),
        onPointerCancel: (_) => _reset(),
        child: TweenAnimationBuilder<Offset>(
          tween: Tween(end: _angle),
          duration:
              _tracking ? Duration.zero : const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          builder: (context, angle, child) => Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, .002)
              ..rotateX(-angle.dy * .15)
              ..rotateY(angle.dx * .15),
            child: HomeTap(
              onTap: widget.onTap,
              onLongPress: widget.onLongPress,
              child: Semantics(
                label: title == null
                    ? AppStrings.translations(context).homeEmptySlot
                    : null,
                child: Container(
                  decoration: BoxDecoration(
                    color: p.softSurface,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: (widget.highlighted ? p.primary : p.accent)
                          .withValues(alpha: widget.highlighted ? .8 : .18),
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      child!,
                      if (angle.distance > .01)
                        IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment(-1 + angle.dx, -1 + angle.dy),
                                end: Alignment(1 + angle.dx, 1 + angle.dy),
                                colors: [
                                  p.accent.withValues(alpha: 0),
                                  p.accent.withValues(
                                      alpha:
                                          math.min(.35, angle.distance * .34)),
                                  p.accent.withValues(alpha: 0),
                                ],
                                stops: const [.23, .48, .72],
                              ),
                            ),
                          ),
                        ),
                      if (title != null)
                        PositionedDirectional(
                          bottom: 0,
                          start: 0,
                          end: 0,
                          child: Container(
                            color: p.softSurface.withValues(alpha: .90),
                            padding: EdgeInsets.fromLTRB(
                                6, 4, 6, widget.large ? 8 : 5),
                            child: Text(title,
                                maxLines: 1,
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: p.text,
                                      fontWeight: FontWeight.w700,
                                    )),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          child: HomeGoodsPhoto(
            item: widget.item,
            fit: widget.large ? BoxFit.contain : BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
