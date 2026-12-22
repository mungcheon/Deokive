import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as cloud;

import '../config/cloud_archive_config.dart';
import '../l10n/app_strings.dart';
import '../state/app_state.dart';
import '../theme/deokive_palette.dart';
import '../widgets/deokive_header_title.dart';
import '../widgets/home_collection.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key, this.client, this.deviceOnly = false});

  final cloud.SupabaseClient? client;
  final bool deviceOnly;

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late final AnimationController _bounceController;
  late final Animation<double> _bounceAnim;
  late final AnimationController _sparkleController;
  bool _starting = false;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
    _bounceAnim = Tween<double>(begin: 0.96, end: 1.06).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeInOut),
    );
    _sparkleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _bounceController.dispose();
    _sparkleController.dispose();
    super.dispose();
  }

  Future<void> _startOnDevice() async {
    if (_starting) return;
    final app = context.read<AppState>();
    final l = AppStrings.translations(context);
    setState(() => _starting = true);
    try {
      final success = widget.deviceOnly
          ? await app.startWithAutoNickname()
          : await app.startDeviceGuest();
      if (!success && mounted) {
        await _notice(l.cloudActionError, l.retry);
      }
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  Future<void> _signIn(cloud.OAuthProvider provider) async {
    final client = widget.client;
    if (_starting || client == null) return;
    final l = AppStrings.translations(context);
    setState(() => _starting = true);
    try {
      if (provider == cloud.OAuthProvider.google &&
          !await CloudArchiveConfig.isGoogleSignInEnabled()) {
        if (mounted) {
          await _notice(l.cloudGoogleUnavailable, l.cloudGoogleAlternative);
        }
        return;
      }
      final browser = Uri.base;
      final redirect = Uri(
        scheme: browser.scheme,
        host: browser.host,
        port: browser.hasPort ? browser.port : null,
        path: browser.path,
      );
      if (!await client.auth
          .signInWithOAuth(provider, redirectTo: redirect.toString())) {
        throw StateError('Could not open OAuth provider.');
      }
    } catch (_) {
      if (mounted) {
        if (provider == cloud.OAuthProvider.google) {
          await _notice(l.cloudGoogleUnavailable, l.cloudGoogleAlternative);
        } else {
          await _notice(l.cloudActionError, l.cloudActionHelp);
        }
      }
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  Future<void> _notice(String title, String message) => showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(AppStrings.translations(context).confirm),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final pinkSpec = paletteSpecFor(AppPalette.zeroTwoPink);
    final theme = Theme.of(context);
    final palette = theme.extension<DeokivePalette>();
    final pinkPrimary = palette?.primary ?? pinkSpec.primary;
    final pinkBackground = palette?.background ?? pinkSpec.background;
    final pinkDeep = palette?.text ?? pinkSpec.text;
    final softSurface = palette?.softSurface ?? theme.colorScheme.surface;
    final canSignIn = !_starting && widget.client != null;

    return Theme(
      data: Theme.of(context).copyWith(
        scaffoldBackgroundColor: pinkBackground,
      ),
      child: Scaffold(
        appBar: deokiveAppBar(screenTitle: l.login),
        backgroundColor: pinkBackground,
        body: Stack(
          children: [
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _sparkleController,
                builder: (context, _) => CustomPaint(
                  painter: _SparklePainter(
                    progress: _sparkleController.value,
                    color: pinkPrimary,
                    highlight: softSurface,
                  ),
                ),
              ),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 24,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 48,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 430),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Center(
                                child: ScaleTransition(
                                  scale: _bounceAnim,
                                  child: Image.asset(
                                    'lib/logo.png',
                                    height: 140,
                                    color: pinkPrimary,
                                    colorBlendMode: BlendMode.srcIn,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                '좋아하는 굿즈를 차곡차곡 기록해요',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.6,
                                  color: pinkDeep.withValues(alpha: 0.70),
                                ),
                              ),
                              const SizedBox(height: 12),
                              _AboutCard(
                                primary: pinkPrimary,
                                deep: pinkDeep,
                                surface: softSurface,
                              ),
                              const SizedBox(height: 20),
                              if (_starting) const LinearProgressIndicator(),
                              if (widget.deviceOnly)
                                HomeSpring(
                                  enabled: !_starting,
                                  child: FilledButton(
                                    onPressed:
                                        _starting ? null : _startOnDevice,
                                    child: Text(l.deviceSignIn),
                                  ),
                                )
                              else ...[
                                HomeSpring(
                                  enabled: canSignIn,
                                  child: FilledButton(
                                    onPressed: canSignIn
                                        ? () =>
                                            _signIn(cloud.OAuthProvider.kakao)
                                        : null,
                                    child: Text(l.cloudKakao),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                HomeSpring(
                                  enabled: canSignIn,
                                  child: OutlinedButton(
                                    onPressed: canSignIn
                                        ? () =>
                                            _signIn(cloud.OAuthProvider.google)
                                        : null,
                                    child: Text(l.cloudGoogle),
                                  ),
                                ),
                                if (widget.client == null) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    CloudArchiveConfig.allowsBrowserOrigin
                                        ? '${l.cloudConnectionHelp}\n${CloudArchiveConfig.invalidDefines.join(', ')}'
                                        : l.cloudNeedsHttps,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                                const SizedBox(height: 14),
                                TextButton(
                                  onPressed: _starting ? null : _startOnDevice,
                                  child: Text(l.deviceSignIn),
                                ),
                              ],
                              const SizedBox(height: 10),
                            ],
                          ),
                        ),
                      ),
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

class _AboutCard extends StatelessWidget {
  final Color primary;
  final Color deep;
  final Color surface;

  const _AboutCard({
    required this.primary,
    required this.deep,
    required this.surface,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: surface.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: primary.withValues(alpha: 0.25), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome_rounded, size: 16, color: primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '좋아하는 모든 순간을 기록해요',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: deep,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '굿즈를 정리하고, 컬렉션의 즐거움까지 채우는 나만의 굿즈 아카이브예요.',
            style: TextStyle(
              fontSize: 12,
              height: 1.55,
              color: deep.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}

class _SparklePainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color highlight;

  _SparklePainter({
    required this.progress,
    required this.color,
    required this.highlight,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final stars = <_StarPos>[
      const _StarPos(0.12, 0.16, 1.0),
      const _StarPos(0.84, 0.12, 0.8),
      const _StarPos(0.18, 0.80, 1.2),
      const _StarPos(0.90, 0.74, 1.1),
      const _StarPos(0.54, 0.10, 0.9),
      const _StarPos(0.66, 0.88, 1.0),
    ];
    for (var i = 0; i < stars.length; i++) {
      final star = stars[i];
      final phase = (progress + i * 0.13) % 1.0;
      final alpha = (0.25 + (0.75 * (0.5 + 0.5 * (1 - (phase * 2 - 1).abs()))))
          .clamp(0.0, 1.0);
      final paint = Paint()
        ..color = color.withValues(alpha: alpha * 0.28)
        ..style = PaintingStyle.fill;
      final center = Offset(size.width * star.dx, size.height * star.dy);
      canvas.drawCircle(center, 6 * star.scale, paint);
      canvas.drawCircle(
        center,
        2.2 * star.scale,
        Paint()..color = highlight.withValues(alpha: alpha * 0.9),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SparklePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.highlight != highlight;
  }
}

class _StarPos {
  final double dx;
  final double dy;
  final double scale;

  const _StarPos(this.dx, this.dy, this.scale);
}
