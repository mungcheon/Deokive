import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../theme/deokive_palette.dart';

const int kMaxShowcaseBackgroundTier = 4;

int unlockedShowcaseTier(int profileLevel) =>
    (profileLevel ~/ 5).clamp(0, kMaxShowcaseBackgroundTier);

String showcaseTierLabel(BuildContext context, int tier) {
  final l = AppStrings.translations(context);
  return switch (tier) {
    0 => l.badgeBackgroundLinen,
    1 => l.badgeBackgroundCloud,
    2 => l.badgeBackgroundPetal,
    3 => l.badgeBackgroundWave,
    4 => l.badgeBackgroundStars,
    _ => l.badgeBackgroundOff,
  };
}

class BadgeShowcaseBackground extends StatelessWidget {
  const BadgeShowcaseBackground(
      {super.key, required this.tier, required this.child});

  final int tier;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (tier < 0) return child;
    final palette = Theme.of(context).extension<DeokivePalette>()!;
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: CustomPaint(
        painter: ShowcaseTierBackgroundPainter(
          tier: tier,
          primary: palette.primary,
          accent: palette.accent,
          background: palette.background,
        ),
        child: child,
      ),
    );
  }
}

/// Decorative patterns using the active app palette, drawn behind badges.
class ShowcaseTierBackgroundPainter extends CustomPainter {
  const ShowcaseTierBackgroundPainter({
    required this.tier,
    required this.primary,
    required this.accent,
    required this.background,
  });

  final int tier;
  final Color primary;
  final Color accent;
  final Color background;

  @override
  void paint(Canvas canvas, Size size) {
    if (tier < 0 || size.isEmpty) return;
    final rect = Offset.zero & size;
    final level = tier.clamp(0, kMaxShowcaseBackgroundTier);
    final base = Color.alphaBlend(
        primary.withValues(alpha: .12 + level * .035), background);
    final end = Color.alphaBlend(
        accent.withValues(alpha: .08 + level * .035), background);
    canvas.save();
    canvas.clipRect(rect);
    canvas.drawRect(
        rect,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [base, end],
          ).createShader(rect));
    switch (level) {
      case 0:
        _linen(canvas, size);
      case 1:
        _clouds(canvas, size);
      case 2:
        _petals(canvas, size);
      case 3:
        _waves(canvas, size);
      case 4:
        _stars(canvas, size);
    }
    canvas.restore();
  }

  void _linen(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = primary.withValues(alpha: .16)
      ..strokeWidth = .8;
    const gap = 12.0;
    for (double x = 0; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
  }

  void _clouds(Canvas canvas, Size size) {
    final paint = Paint()..color = background.withValues(alpha: .74);
    for (final position in [
      const Offset(.08, .24),
      const Offset(.76, .14),
      const Offset(.88, .82)
    ]) {
      final center =
          Offset(size.width * position.dx, size.height * position.dy);
      final radius = size.shortestSide * .20;
      for (final (dx, dy, scale) in [
        (-.65, .2, .72),
        (0.0, -.32, 1.0),
        (.75, .13, .82)
      ]) {
        canvas.drawCircle(
            center + Offset(dx * radius, dy * radius), radius * scale, paint);
      }
    }
  }

  void _petals(Canvas canvas, Size size) {
    final radius = size.shortestSide * .075;
    final petal = Paint()..color = accent.withValues(alpha: .34);
    final centerPaint = Paint()..color = primary.withValues(alpha: .48);
    for (final point in [
      const Offset(.10, .18),
      const Offset(.86, .25),
      const Offset(.16, .84),
      const Offset(.90, .77)
    ]) {
      canvas.save();
      canvas.translate(size.width * point.dx, size.height * point.dy);
      for (var i = 0; i < 6; i++) {
        canvas.drawOval(
            Rect.fromCenter(
                center: Offset(0, -radius),
                width: radius * 1.08,
                height: radius * 1.7),
            petal);
        canvas.rotate(math.pi / 3);
      }
      canvas.drawCircle(Offset.zero, radius * .36, centerPaint);
      canvas.restore();
    }
  }

  void _waves(Canvas canvas, Size size) {
    for (final (height, color) in [
      (.62, accent.withValues(alpha: .28)),
      (.78, primary.withValues(alpha: .24))
    ]) {
      final y = size.height * height;
      final wave = Path()
        ..moveTo(0, y)
        ..cubicTo(size.width * .24, y - size.height * .35, size.width * .68,
            y + size.height * .28, size.width, y - size.height * .12)
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height)
        ..close();
      canvas.drawPath(wave, Paint()..color = color);
    }
  }

  void _stars(Canvas canvas, Size size) {
    final paint = Paint()..color = primary.withValues(alpha: .44);
    final glow = Paint()..color = background.withValues(alpha: .82);
    final radius = size.shortestSide * .034;
    const points = [
      Offset(.08, .18),
      Offset(.22, .13),
      Offset(.84, .12),
      Offset(.92, .42),
      Offset(.08, .71),
      Offset(.25, .89),
      Offset(.74, .83),
      Offset(.93, .90)
    ];
    for (var i = 0; i < points.length; i++) {
      final c = Offset(size.width * points[i].dx, size.height * points[i].dy);
      if (i.isEven) {
        canvas.drawCircle(c, radius * .52, glow);
      } else {
        final star = Path()
          ..moveTo(c.dx, c.dy - radius * 2)
          ..lineTo(c.dx + radius * .5, c.dy - radius * .5)
          ..lineTo(c.dx + radius * 2, c.dy)
          ..lineTo(c.dx + radius * .5, c.dy + radius * .5)
          ..lineTo(c.dx, c.dy + radius * 2)
          ..lineTo(c.dx - radius * .5, c.dy + radius * .5)
          ..lineTo(c.dx - radius * 2, c.dy)
          ..lineTo(c.dx - radius * .5, c.dy - radius * .5)
          ..close();
        canvas.drawPath(star, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant ShowcaseTierBackgroundPainter old) =>
      old.tier != tier ||
      old.primary != primary ||
      old.accent != accent ||
      old.background != background;
}
