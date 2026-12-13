import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../theme/deokive_palette.dart';

AppBar deokiveAppBar(
    {String? screenTitle, Widget? leading, List<Widget>? actions}) {
  return AppBar(
    centerTitle: true,
    title: Semantics(label: screenTitle, child: const DeokiveHeaderTitle()),
    leading: leading,
    actions: actions,
  );
}

class DeokiveHeaderTitle extends StatefulWidget {
  const DeokiveHeaderTitle({super.key});

  @override
  State<DeokiveHeaderTitle> createState() => _DeokiveHeaderTitleState();
}

class _DeokiveHeaderTitleState extends State<DeokiveHeaderTitle>
    with SingleTickerProviderStateMixin {
  late final _beat = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 580),
  );
  late final _scale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.15), weight: 24),
    TweenSequenceItem(tween: Tween(begin: 1.15, end: 1.0), weight: 26),
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.10), weight: 20),
    TweenSequenceItem(tween: Tween(begin: 1.10, end: 1.0), weight: 30),
  ]).animate(_beat);

  @override
  void dispose() {
    _beat.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<DeokivePalette>();
    final label = AppStrings.translations(context).homeBrand;
    return IconButton(
      tooltip: label,
      onPressed: () {
        if (!MediaQuery.disableAnimationsOf(context)) {
          _beat.forward(from: 0);
        }
      },
      icon: ScaleTransition(
        scale: _scale,
        child: Image.asset(
          'lib/logo.png',
          height: 28,
          fit: BoxFit.contain,
          color: palette?.primary,
          colorBlendMode: BlendMode.srcIn,
          errorBuilder: (context, error, stackTrace) => Icon(
              Icons.inventory_2_outlined,
              size: 28,
              color: palette?.primary),
        ),
      ),
    );
  }
}
