import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/generated/app_localizations.dart';
import '../state/app_state.dart';
import '../theme/deokive_palette.dart';
import '../widgets/deokive_avatar.dart';
import '../widgets/deokive_header_title.dart';

class AvatarEditorScreen extends StatefulWidget {
  const AvatarEditorScreen({super.key});

  @override
  State<AvatarEditorScreen> createState() => _AvatarEditorScreenState();
}

class _AvatarEditorScreenState extends State<AvatarEditorScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const _tabCount = 5;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabCount, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        final theme = Theme.of(context);
        final strings = AppLocalizations.of(context);
        final tabTitles = [
          strings.avatarBackground,
          strings.avatarBody,
          strings.avatarHair,
          strings.avatarOutfit,
          strings.avatarAccessory,
        ];
        final palette = theme.extension<DeokivePalette>()!;
        final outfitColors = deokiveAvatarOutfitColors(palette);
        final screenHeight = MediaQuery.sizeOf(context).height;
        final previewSize = screenHeight < 760 ? 168.0 : 220.0;

        return Scaffold(
          appBar: deokiveAppBar(screenTitle: strings.avatarTitle),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                      child: Column(
                        children: [
                          SizedBox(
                            height: previewSize,
                            child: AspectRatio(
                              aspectRatio: 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(22),
                                  border: Border.all(
                                    color:
                                        palette.primary.withValues(alpha: 0.30),
                                  ),
                                ),
                                child: DeokiveAvatar(
                                  palette: palette,
                                  bodyType: appState.avatarBodyType,
                                  backgroundType: appState.avatarBackgroundType,
                                  hairStyle: appState.avatarHairStyle,
                                  hairColorIndex: appState.avatarHairColorIndex,
                                  accentColorIndex:
                                      appState.avatarAccentColorIndex,
                                  outfitColorIndex:
                                      appState.avatarOutfitColorIndex,
                                  skinToneIndex: appState.avatarSkinToneIndex,
                                  hasHat: appState.avatarHasHat,
                                  hasCape: appState.avatarHasCape,
                                  hasHandheld: appState.avatarHasHandheld,
                                  hasBackRibbon: appState.avatarHasBackRibbon,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Material(
                    color: Colors.transparent,
                    child: TabBar(
                      controller: _tabController,
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      tabs: tabTitles.map((title) => Tab(text: title)).toList(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _EditorPane(
                          title: strings.avatarBackground,
                          child: _AssetOptionGrid(
                            labels: List.generate(
                                deokiveAvatarBackgroundAssets.length,
                                (index) =>
                                    '${strings.avatarBackground} ${index + 1}'),
                            assets: deokiveAvatarBackgroundAssets,
                            selectedIndex: appState.avatarBackgroundType,
                            fit: BoxFit.cover,
                            onTap: (index) => appState.updateAvatar(
                              backgroundType: index,
                            ),
                          ),
                        ),
                        _EditorPane(
                          title: strings.avatarBody,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _AssetOptionGrid(
                                labels: [
                                  strings.avatarMasculine,
                                  strings.avatarFeminine
                                ],
                                assets: deokiveAvatarBodyAssets,
                                selectedIndex: appState.avatarBodyType,
                                onTap: (index) => appState.updateAvatar(
                                  bodyType: index,
                                ),
                              ),
                              const SizedBox(height: 18),
                              Text(
                                strings.avatarSkinTone,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 10),
                              _ColorPaletteWrap(
                                colors: deokiveAvatarSkinColors,
                                labels: [
                                  strings.colorBasic,
                                  strings.colorLight,
                                  strings.colorPeach,
                                  strings.colorTan,
                                  strings.colorBrown,
                                  strings.colorBlue,
                                  strings.colorPurple,
                                  strings.colorPink,
                                ],
                                selectedIndex: appState.avatarSkinToneIndex,
                                onTap: (index) => appState.updateAvatar(
                                  skinToneIndex:
                                      appState.avatarSkinToneIndex == index
                                          ? -1
                                          : index,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _EditorPane(
                          title: strings.avatarHair,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _AssetOptionGrid(
                                labels: [strings.avatarBob],
                                assets: deokiveAvatarHairAssets,
                                selectedIndex: appState.avatarHairStyle,
                                onTap: (index) => appState.updateAvatar(
                                  hairStyle: index,
                                ),
                              ),
                              const SizedBox(height: 18),
                              Text(
                                strings.avatarHairColor,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 10),
                              _ColorPaletteWrap(
                                colors: deokiveAvatarHairColors,
                                labels: [
                                  strings.colorBrown,
                                  strings.colorBlack,
                                  strings.colorCamel,
                                  strings.colorBlue,
                                  strings.colorPink,
                                  strings.colorMint,
                                ],
                                selectedIndex: appState.avatarHairColorIndex,
                                onTap: (index) => appState.updateAvatar(
                                  hairColorIndex:
                                      appState.avatarHairColorIndex == index
                                          ? -1
                                          : index,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _EditorPane(
                          title: strings.avatarOutfit,
                          child: _ColorPaletteWrap(
                            colors: outfitColors,
                            labels: List.generate(
                                outfitColors.length,
                                (index) =>
                                    '${strings.avatarOutfit} ${index + 1}'),
                            selectedIndex: appState.avatarOutfitColorIndex,
                            onTap: (index) => appState.updateAvatar(
                              outfitColorIndex:
                                  appState.avatarOutfitColorIndex == index
                                      ? -1
                                      : index,
                            ),
                          ),
                        ),
                        _EditorPane(
                          title: strings.avatarAccessory,
                          child: _AccessoryOptionGrid(
                            assets: deokiveAvatarAccessoryAssets,
                            labels: [
                              strings.avatarAntlers,
                              strings.avatarNose,
                              strings.avatarBag,
                              strings.avatarRibbon
                            ],
                            selectedStates: [
                              appState.avatarHasHat,
                              appState.avatarHasCape,
                              appState.avatarHasHandheld,
                              appState.avatarHasBackRibbon,
                            ],
                            onTap: [
                              () => appState.updateAvatar(
                                    hasHat: !appState.avatarHasHat,
                                  ),
                              () => appState.updateAvatar(
                                    hasCape: !appState.avatarHasCape,
                                  ),
                              () => appState.updateAvatar(
                                    hasHandheld: !appState.avatarHasHandheld,
                                  ),
                              () => appState.updateAvatar(
                                    hasBackRibbon:
                                        !appState.avatarHasBackRibbon,
                                  ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _EditorPane extends StatelessWidget {
  final String title;
  final Widget child;

  const _EditorPane({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}

class _AssetOptionGrid extends StatelessWidget {
  final List<String> labels;
  final List<String> assets;
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final BoxFit fit;

  const _AssetOptionGrid({
    required this.labels,
    required this.assets,
    required this.selectedIndex,
    required this.onTap,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.95,
      ),
      itemCount: labels.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return _SelectableCard(
            label: AppLocalizations.of(context).avatarUnset,
            selected: selectedIndex < 0,
            onTap: () => onTap(-1),
            child: const Center(
              child: Icon(Icons.do_not_disturb_alt_rounded, size: 34),
            ),
          );
        }

        final assetIndex = index - 1;
        return _SelectableCard(
          label: labels[assetIndex],
          selected: selectedIndex == assetIndex,
          onTap: () => onTap(assetIndex),
          child: Image.asset(
            assets[assetIndex],
            fit: fit,
            alignment: Alignment.center,
            errorBuilder: (context, error, stackTrace) {
              return const Center(
                child: Icon(Icons.broken_image_outlined, size: 28),
              );
            },
          ),
        );
      },
    );
  }
}

class _AccessoryOptionGrid extends StatelessWidget {
  final List<String> assets;
  final List<String> labels;
  final List<bool> selectedStates;
  final List<VoidCallback> onTap;

  const _AccessoryOptionGrid({
    required this.assets,
    required this.labels,
    required this.selectedStates,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.95,
      ),
      itemCount: labels.length,
      itemBuilder: (context, index) {
        return _SelectableCard(
          label: labels[index],
          selected: selectedStates[index],
          onTap: onTap[index],
          child: Image.asset(
            assets[index],
            fit: BoxFit.contain,
            alignment: Alignment.center,
            errorBuilder: (context, error, stackTrace) {
              return const Center(
                child: Icon(Icons.broken_image_outlined, size: 28),
              );
            },
          ),
        );
      },
    );
  }
}

class _SelectableCard extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  const _SelectableCard({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: selected
              ? theme.colorScheme.primary.withValues(alpha: 0.10)
              : theme.colorScheme.surface,
          border: Border.all(
            color: selected ? theme.colorScheme.primary : theme.dividerColor,
            width: selected ? 2 : 1,
          ),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  color: theme.colorScheme.surfaceContainerHighest,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      child,
                      if (selected)
                        const Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(Icons.check_circle),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ColorPaletteWrap extends StatelessWidget {
  final List<Color> colors;
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _ColorPaletteWrap({
    required this.colors,
    required this.labels,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 12,
      children: List.generate(
        colors.length,
        (index) => _LabeledColorDot(
          color: colors[index],
          label: labels[index],
          selected: selectedIndex == index,
          onTap: () => onTap(index),
        ),
      ),
    );
  }
}

class _LabeledColorDot extends StatelessWidget {
  final Color color;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _LabeledColorDot({
    required this.color,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 68,
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: onTap,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color,
                border: Border.all(
                  color: selected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.black.withValues(alpha: 0.08),
                  width: selected ? 3 : 1.4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: selected
                  ? const Icon(Icons.check, size: 18, color: Colors.white)
                  : null,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
