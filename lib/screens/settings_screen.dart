import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../l10n/app_language.dart';
import '../l10n/app_strings.dart';
import '../state/app_state.dart';
import '../theme/deokive_palette.dart';
import '../theme/font_catalog.dart';
import '../widgets/deokive_header_title.dart';
import 'auth_screen.dart';
import 'cloud_archive_screen.dart';
import 'device_backup_screen.dart';
import '../l10n/generated/app_localizations.dart';
import '../config/cloud_archive_config.dart';
import 'support_write_screen.dart';

const bool _showGoogleUi = false;

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<Uint8List?> _pickProfileImage(BuildContext context) async {
    final picker = ImagePicker();
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: Text(context.l10n.cameraCapture),
                onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(context.l10n.chooseFromLibrary),
                onTap: () => Navigator.pop(sheetContext, ImageSource.gallery),
              ),
            ],
          ),
        );
      },
    );

    if (source == null) return null;
    final result = await picker.pickImage(source: source, imageQuality: 92);
    if (result == null) return null;
    final pickedBytes = await result.readAsBytes();
    if (!context.mounted) return null;
    return _openProfileImageEditor(context, pickedBytes);
  }

  Future<Uint8List?> _openProfileImageEditor(
    BuildContext context,
    Uint8List originalBytes,
  ) async {
    final codec = await ui.instantiateImageCodec(originalBytes);
    final frame = await codec.getNextFrame();
    final image = frame.image;
    if (!context.mounted) return null;
    const previewSize = 240.0;
    final baseScale = math.max(
      previewSize / image.width,
      previewSize / image.height,
    );
    double zoom = 1;
    double offsetX = 0;
    double offsetY = 0;

    return showDialog<Uint8List>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            double maxOffsetX() {
              final displayedWidth = image.width * baseScale * zoom;
              return math.max(0, (displayedWidth - previewSize) / 2);
            }

            double maxOffsetY() {
              final displayedHeight = image.height * baseScale * zoom;
              return math.max(0, (displayedHeight - previewSize) / 2);
            }

            void clampOffsets() {
              offsetX = offsetX.clamp(-maxOffsetX(), maxOffsetX());
              offsetY = offsetY.clamp(-maxOffsetY(), maxOffsetY());
            }

            final displayedWidth = image.width * baseScale * zoom;
            final displayedHeight = image.height * baseScale * zoom;
            final left = (previewSize - displayedWidth) / 2 + offsetX;
            final top = (previewSize - displayedHeight) / 2 + offsetY;

            Future<Uint8List> exportImage() async {
              final scale = baseScale * zoom;
              final cropLeft =
                  ((image.width * scale - previewSize) / 2 - offsetX) / scale;
              final cropTop =
                  ((image.height * scale - previewSize) / 2 - offsetY) / scale;
              final cropSize = previewSize / scale;
              final srcRect = Rect.fromLTWH(
                cropLeft
                    .clamp(0, math.max(0, image.width - cropSize))
                    .toDouble(),
                cropTop
                    .clamp(0, math.max(0, image.height - cropSize))
                    .toDouble(),
                cropSize.clamp(1, image.width.toDouble()).toDouble(),
                cropSize.clamp(1, image.height.toDouble()).toDouble(),
              );
              const outputSize = 900.0;
              final recorder = ui.PictureRecorder();
              final canvas = Canvas(recorder);
              final clipPath = Path()
                ..addOval(
                  const Rect.fromLTWH(0, 0, outputSize, outputSize),
                );
              canvas.clipPath(clipPath);
              canvas.drawImageRect(
                image,
                srcRect,
                const Rect.fromLTWH(0, 0, outputSize, outputSize),
                Paint(),
              );
              final rendered = await recorder.endRecording().toImage(
                    outputSize.toInt(),
                    outputSize.toInt(),
                  );
              final byteData =
                  await rendered.toByteData(format: ui.ImageByteFormat.png);
              return byteData!.buffer.asUint8List();
            }

            return AlertDialog(
              title: Text(context.l10n.settingsAdjustPhoto),
              content: SizedBox(
                width: 360,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: SizedBox(
                        width: previewSize,
                        height: previewSize,
                        child: GestureDetector(
                          onPanUpdate: (details) {
                            setDialogState(() {
                              offsetX += details.delta.dx;
                              offsetY += details.delta.dy;
                              clampOffsets();
                            });
                          },
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.black12,
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                ),
                              ),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(24),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      left: left,
                                      top: top,
                                      child: Image.memory(
                                        originalBytes,
                                        width: displayedWidth,
                                        height: displayedHeight,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const Positioned.fill(
                                      child: IgnorePointer(
                                        child: CustomPaint(
                                          painter: _ProfileCropOverlayPainter(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      context.l10n.settingsPhotoHint,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 16),
                    Text(context.l10n.settingsZoom),
                    Slider(
                      value: zoom,
                      min: 1,
                      max: 3,
                      onChanged: (value) {
                        setDialogState(() {
                          zoom = value;
                          clampOffsets();
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(context.l10n.cancel),
                ),
                FilledButton(
                  onPressed: () async {
                    final cropped = await exportImage();
                    if (!dialogContext.mounted) return;
                    Navigator.pop(dialogContext, cropped);
                  },
                  child: Text(context.l10n.settingsApply),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _openProfileEditDialog(
    BuildContext context,
    AppState appState,
  ) async {
    if (!appState.canEditProfile) return;

    final nameController =
        TextEditingController(text: appState.currentDisplayName);
    final isAdmin = appState.isAdminSession;
    Uint8List? selectedImage;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(context.l10n.editProfile),
              content: SizedBox(
                width: 420,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: GestureDetector(
                          onTap: () async {
                            final image = await _pickProfileImage(context);
                            if (image == null) return;
                            setDialogState(() => selectedImage = image);
                          },
                          child: CircleAvatar(
                            radius: 42,
                            backgroundColor: Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest,
                            backgroundImage: selectedImage != null
                                ? MemoryImage(selectedImage!)
                                : (appState.profileImageBytes != null
                                    ? MemoryImage(appState.profileImageBytes!)
                                    : null) as ImageProvider<Object>?,
                            child: selectedImage == null &&
                                    appState.profileImageBytes == null
                                ? const Icon(Icons.person_outline, size: 32)
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: nameController,
                        maxLength: 15,
                        enabled: !isAdmin,
                        decoration: InputDecoration(
                          labelText: context.l10n.displayName,
                          counterText: '',
                          helperText: isAdmin
                              ? context.l10n.settingsAdminNickname
                              : context.l10n.settingsNicknameLimit,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(context.l10n.cancel),
                ),
                FilledButton(
                  onPressed: () async {
                    final success = await appState.setProfile(
                      name: nameController.text.trim(),
                      handle: '',
                      id: null,
                      imageBytes: selectedImage,
                    );
                    if (!context.mounted || !dialogContext.mounted) return;
                    if (!success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            context.l10n.profileSaveError,
                          ),
                        ),
                      );
                      return;
                    }
                    Navigator.pop(dialogContext);
                  },
                  child: Text(context.l10n.save),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _openPaletteSheet(
      BuildContext context, AppState appState) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: deokivePalettes.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final spec = deokivePalettes[index];
              final selected = spec.palette == appState.appPalette;
              return ListTile(
                leading: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _PaletteDot(color: spec.primary),
                    const SizedBox(width: 6),
                    _PaletteDot(color: spec.accent),
                    const SizedBox(width: 6),
                    _PaletteDot(color: spec.background),
                  ],
                ),
                title: Text(_paletteLabel(spec, context.l10n)),
                trailing: selected ? const Icon(Icons.check_rounded) : null,
                onTap: () {
                  appState.setAppPalette(spec.palette);
                  Navigator.pop(sheetContext);
                },
              );
            },
          ),
        );
      },
    );
  }

  Future<void> _openLanguageSheet(
    BuildContext context,
    AppState appState,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: AppLanguage.values.map((language) {
              final selected = appState.appLanguage == language;
              return ListTile(
                title: Text(language.label),
                trailing: selected ? const Icon(Icons.check_rounded) : null,
                onTap: () {
                  appState.setAppLanguage(language);
                  Navigator.pop(sheetContext);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Future<void> _openFontSizeSheet(
    BuildContext context,
    AppState appState,
  ) async {
    final current = AppFontSizeX.fromScale(appState.fontScale);
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: AppFontSize.values.map((size) {
              final selected = size == current;
              return ListTile(
                title: Text(
                  _fontSizeLabel(size, context.l10n),
                  style: TextStyle(fontSize: 14 * size.scale),
                ),
                trailing: selected ? const Icon(Icons.check_rounded) : null,
                onTap: () {
                  appState.setFontScale(size.scale);
                  Navigator.pop(sheetContext);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Future<void> _openFontFamilySheet(
    BuildContext context,
    AppState appState,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: kAppFonts.map((font) {
              final selected = (appState.fontFamily ?? 'pretendard') == font.id;
              return ListTile(
                title: Text(
                  _fontLabel(font, context.l10n),
                  style: TextStyle(
                    fontFamily: fontFamilyFor(font.id) ?? 'Pretendard',
                  ),
                ),
                trailing: selected ? const Icon(Icons.check_rounded) : null,
                onTap: () {
                  appState.setFontFamily(
                    font.id == 'pretendard' ? null : font.id,
                  );
                  Navigator.pop(sheetContext);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Future<void> _confirmDeleteNickname(
    BuildContext context,
    AppState appState,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(AppStrings.translations(context).unlinkDeviceTitle),
          content: Text(AppStrings.translations(context).unlinkDevicePrompt),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(context.l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(context.l10n.settingsUnlink),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !context.mounted) return;
    await appState.clearDeviceNicknamePreservingLocalData();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.settingsUnlinked),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        final theme = Theme.of(context);
        final palette = theme.extension<DeokivePalette>()!;
        final selectedPaletteSpec = paletteSpecFor(appState.appPalette);
        final strings = AppStrings.of(appState.appLanguage);

        return Scaffold(
          appBar: deokiveAppBar(),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 34,
                            backgroundColor: palette.softSurface,
                            backgroundImage: appState.profileImageBytes != null
                                ? MemoryImage(appState.profileImageBytes!)
                                : null,
                            child: appState.profileImageBytes == null
                                ? const Icon(Icons.person_outline, size: 28)
                                : null,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  appState.currentDisplayName,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (!appState.isLoggedIn) ...[
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const AuthScreen(),
                                    ),
                                  );
                                },
                                child: Text(context.l10n.settingsNickname),
                              ),
                            ),
                            if (_showGoogleUi) ...[
                              const SizedBox(width: 8),
                              Expanded(
                                child: FilledButton(
                                  onPressed: appState.supportsGoogleSignIn
                                      ? () async {
                                          final success =
                                              await appState.signInWithGoogle();
                                          if (!context.mounted || success)
                                            return;
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                appState.googleSignInMessage,
                                              ),
                                            ),
                                          );
                                        }
                                      : null,
                                  child: Text(context.l10n.loginWithGoogle),
                                ),
                              ),
                            ],
                          ],
                        ),
                        if (_showGoogleUi) ...[
                          const SizedBox(height: 10),
                          Text(
                            appState.googleSignInMessage,
                            style: theme.textTheme.bodySmall,
                          ),
                          if (appState.googleSignInDebugError != null) ...[
                            const SizedBox(height: 8),
                            SelectableText(
                              appState.googleSignInDebugError!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.error,
                              ),
                            ),
                          ],
                        ],
                      ] else ...[
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () =>
                                    _openProfileEditDialog(context, appState),
                                child: Text(context.l10n.editProfile),
                              ),
                            ),
                            if (!appState.isAdminSession &&
                                !appState.isCloudAccount) ...[
                              const SizedBox(width: 8),
                              Expanded(
                                child: FilledButton(
                                  onPressed: () =>
                                      _confirmDeleteNickname(context, appState),
                                  child: Text(context.l10n.settingsUnlink),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (CloudArchiveConfig.signInEnabled)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.cloud_outlined),
                    title: Text(appState.isDeviceGuest
                        ? AppStrings.translations(context).login
                        : AppStrings.translations(context).cloudAccountTitle),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () async {
                      if (appState.isDeviceGuest) {
                        await appState.leaveDeviceGuest();
                        if (context.mounted) {
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst);
                        }
                      } else {
                        await Navigator.of(context)
                            .push(MaterialPageRoute<void>(
                          builder: (_) => const CloudArchiveScreen(),
                        ));
                      }
                    },
                  ),
                ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.swap_horiz_rounded),
                  title: Text(AppLocalizations.of(context).deviceBackupTitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () =>
                      Navigator.of(context).push(MaterialPageRoute<void>(
                    builder: (_) => const DeviceBackupScreen(),
                  )),
                ),
              ),
              const SizedBox(height: 16),
              if (_showGoogleUi &&
                  appState.isLoggedIn &&
                  appState.authProvider == AuthProviderType.local) ...[
                Card(
                  child: ListTile(
                    leading: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: appState.linkedGoogleEmail != null
                            ? Colors.green.shade50
                            : palette.softSurface,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        appState.linkedGoogleEmail != null
                            ? Icons.check_circle_rounded
                            : Icons.link_rounded,
                        color: appState.linkedGoogleEmail != null
                            ? Colors.green.shade600
                            : palette.primary,
                        size: 20,
                      ),
                    ),
                    title: Text(context.l10n.settingsGoogleLink),
                    subtitle: Text(
                      appState.linkedGoogleEmailMasked ??
                          context.l10n.settingsGoogleHint,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _openGoogleLinkSheet(context, appState),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.palette_outlined),
                      title: Text(context.l10n.settingsPalette),
                      subtitle: Row(
                        children: [
                          _PaletteDot(color: selectedPaletteSpec.primary),
                          const SizedBox(width: 6),
                          _PaletteDot(color: selectedPaletteSpec.accent),
                          const SizedBox(width: 6),
                          _PaletteDot(color: selectedPaletteSpec.background),
                          const SizedBox(width: 8),
                          Flexible(
                              child: Text(_paletteLabel(
                                  selectedPaletteSpec, context.l10n))),
                        ],
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openPaletteSheet(context, appState),
                    ),
                    ListTile(
                      leading: const Icon(Icons.language_rounded),
                      title: Text(strings.languageLabel),
                      subtitle: Text(appState.appLanguage.label),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openLanguageSheet(context, appState),
                    ),
                    ListTile(
                      leading: const Icon(Icons.format_size_rounded),
                      title: Text(context.l10n.settingsTextSize),
                      subtitle: Text(_fontSizeLabel(
                          AppFontSizeX.fromScale(appState.fontScale),
                          context.l10n)),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openFontSizeSheet(context, appState),
                    ),
                    ListTile(
                      leading: const Icon(Icons.text_fields_rounded),
                      title: Text(context.l10n.settingsFont),
                      subtitle: Text(
                        _fontLabel(
                            kAppFonts.firstWhere(
                              (f) =>
                                  f.id == (appState.fontFamily ?? 'pretendard'),
                              orElse: () => kAppFonts.first,
                            ),
                            context.l10n),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openFontFamilySheet(context, appState),
                    ),
                    SwitchListTile(
                      value: appState.darkModeEnabled,
                      title: Text(context.l10n.darkMode),
                      onChanged: appState.setDarkModeEnabled,
                    ),
                    SwitchListTile(
                      value: appState.pushEnabled,
                      title: Text(context.l10n.pushEnabled),
                      onChanged: appState.setPushEnabled,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.support_agent_outlined),
                  title: Text(context.l10n.support),
                  trailing: const Icon(Icons.open_in_new_rounded),
                  onTap: () => openSupportEmail(context),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.gavel_rounded),
                      title: Text(context.l10n.settingsTerms),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openLegal(
                        context,
                        title: context.l10n.settingsTerms,
                        body: context.l10n.settingsTermsBody,
                      ),
                    ),
                    const Divider(height: 0),
                    ListTile(
                      leading: const Icon(Icons.privacy_tip_outlined),
                      title: Text(context.l10n.settingsPrivacy),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openLegal(
                        context,
                        title: context.l10n.settingsPrivacy,
                        body: context.l10n.settingsPrivacyBody,
                      ),
                    ),
                    const Divider(height: 0),
                    ListTile(
                      leading: const Icon(Icons.copyright_outlined),
                      title: Text(context.l10n.settingsLicenses),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openLicenseSummary(context),
                    ),
                    const Divider(height: 0),
                    ListTile(
                      leading: const Icon(Icons.info_outline),
                      title: Text(context.l10n.settingsVersion),
                      subtitle: const Text('1.0.1'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openLegal(BuildContext context,
      {required String title, required String body}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: deokiveAppBar(screenTitle: title),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Text(body, style: const TextStyle(height: 1.5)),
          ),
        ),
      ),
    );
  }

  void _openLicenseSummary(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: deokiveAppBar(screenTitle: context.l10n.settingsLicenses),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                context.l10n.settingsLicenseTitle,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 12),
              Text(
                context.l10n.settingsLicenseIntro,
                style: TextStyle(height: 1.6),
              ),
              const SizedBox(height: 20),
              Text(
                context.l10n.settingsCopyright,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Copyright 2026 Deokive. All rights reserved.',
                style: TextStyle(height: 1.6),
              ),
              const SizedBox(height: 20),
              Text(
                context.l10n.settingsOpenSource,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Flutter SDK\n'
                'provider\n'
                'http\n'
                'hive_ce_flutter\n'
                'google_sign_in\n'
                'image_picker',
                style: TextStyle(height: 1.7),
              ),
              const SizedBox(height: 20),
              Text(
                context.l10n.settingsNotice,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                context.l10n.settingsLicenseHint,
                style: TextStyle(height: 1.6),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => showLicensePage(
                  context: context,
                  applicationName: 'Deokive',
                  applicationLegalese:
                      'Copyright 2026 Deokive. All rights reserved.',
                ),
                child: Text(context.l10n.settingsLicenseButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileCropOverlayPainter extends CustomPainter {
  const _ProfileCropOverlayPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final outer = Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final circle = Path()
      ..addOval(
        Rect.fromCircle(
          center: Offset(size.width / 2, size.height / 2),
          radius: size.width / 2,
        ),
      );
    final overlay = Path.combine(PathOperation.difference, outer, circle);
    canvas.drawPath(
      overlay,
      Paint()..color = Colors.black.withValues(alpha: 0.35),
    );
    canvas.drawOval(
      Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: size.width / 2 - 1,
      ),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = Colors.white.withValues(alpha: 0.92),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PaletteDot extends StatelessWidget {
  final Color color;

  const _PaletteDot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
    );
  }
}

String _googleLinkErrorMessage(BuildContext context, String? code) {
  if (code == null || code.isEmpty) return context.l10n.settingsGoogleLinkError;
  switch (code) {
    case 'cancelled':
      return context.l10n.settingsGoogleLinkCancelled;
    case 'already_linked_elsewhere':
      return context.l10n.settingsGoogleLinkTaken;
    case 'unsupported_platform':
      return context.l10n.googleUnsupported;
    case 'missing_web_client_id':
      return context.l10n.googleNotConfigured;
    case 'not_local_account':
      return context.l10n.settingsGoogleLinkLogin;
    case 'local_account_missing':
      return context.l10n.settingsGoogleLinkMissing;
    default:
      return context.l10n.settingsGoogleLinkError;
  }
}

void _openGoogleLinkSheet(BuildContext context, AppState appState) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (sheetContext) => _GoogleLinkSheet(appState: appState),
  );
}

class _GoogleLinkSheet extends StatefulWidget {
  final AppState appState;
  const _GoogleLinkSheet({required this.appState});

  @override
  State<_GoogleLinkSheet> createState() => _GoogleLinkSheetState();
}

class _GoogleLinkSheetState extends State<_GoogleLinkSheet> {
  bool _busy = false;

  Future<void> _link() async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    final ok = await widget.appState.linkGoogleToCurrentLocalAccount();
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      Navigator.pop(context);
      messenger.showSnackBar(
        SnackBar(content: Text(context.l10n.settingsGoogleSuccess)),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(
            content: Text(_googleLinkErrorMessage(
                context, widget.appState.googleSignInError))),
      );
    }
  }

  Future<void> _unlink() async {
    final messenger = ScaffoldMessenger.of(context);
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dctx) => AlertDialog(
        title: Text(context.l10n.settingsGoogleUnlink),
        content: Text(
          context.l10n.settingsGoogleUnlinkHint,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(dctx, false),
              child: Text(context.l10n.cancel)),
          FilledButton(
              onPressed: () => Navigator.pop(dctx, true),
              child: Text(context.l10n.settingsUnlinkAction)),
        ],
      ),
    );
    if (confirm != true) return;
    setState(() => _busy = true);
    await widget.appState.unlinkGoogleFromCurrentLocalAccount();
    if (!mounted) return;
    setState(() => _busy = false);
    Navigator.pop(context);
    messenger.showSnackBar(
      SnackBar(content: Text(context.l10n.settingsGoogleUnlinked)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = context.watch<AppState>();
    final linkedEmail = appState.linkedGoogleEmailMasked;
    final isLinked = linkedEmail != null;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        4,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isLinked
                      ? Colors.green.shade50
                      : theme.colorScheme.primaryContainer
                          .withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isLinked ? Icons.check_circle_rounded : Icons.link_rounded,
                  color: isLinked
                      ? Colors.green.shade600
                      : theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  context.l10n.settingsGoogleLink,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (isLinked) ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.shade100),
              ),
              child: Row(
                children: [
                  Icon(Icons.account_circle_rounded,
                      color: Colors.green.shade700, size: 28),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.l10n.settingsGoogleLinked,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: Colors.green.shade700,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          linkedEmail,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              context.l10n.settingsGoogleLinkedHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: _busy ? null : _unlink,
              icon: const Icon(Icons.link_off_rounded, size: 18),
              label: Text(context.l10n.settingsUnlinkAction),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
            ),
          ] else ...[
            Text(
              context.l10n.settingsGoogleLinkSetup,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed:
                  (_busy || !appState.supportsGoogleSignIn) ? null : _link,
              icon: _busy
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.link_rounded, size: 18),
              label: Text(_busy
                  ? context.l10n.settingsGoogleLinking
                  : context.l10n.settingsGoogleLinkAction),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
            ),
            if (!appState.supportsGoogleSignIn) ...[
              const SizedBox(height: 10),
              Text(
                appState.googleSignInMessage,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ],
      ),
    );
  }
}

String _paletteLabel(DeokivePaletteSpec spec, AppLocalizations l) =>
    switch (spec.palette) {
      AppPalette.zeroTwoPink => l.paletteZeroTwo,
      AppPalette.pikachuYellow => l.palettePikachu,
      AppPalette.midoriyaGreen => l.paletteMidoriya,
      AppPalette.mikuMint => l.paletteMiku,
      AppPalette.hoshinoPurple => l.paletteHoshino,
      AppPalette.killuaWhite => l.paletteKillua,
      AppPalette.hachiwareBlue => l.paletteHachiware,
      AppPalette.kotoriBeige => l.paletteKotori,
    };

String _fontSizeLabel(AppFontSize size, AppLocalizations l) => switch (size) {
      AppFontSize.small => l.settingsSmall,
      AppFontSize.medium => l.settingsMedium,
      AppFontSize.large => l.settingsLarge,
    };

String _fontLabel(AppFont font, AppLocalizations l) => switch (font.id) {
      'pretendard' => l.settingsDefaultFont,
      'NanumGothic' when l.localeName != 'ko' => 'Nanum Gothic',
      'GowunDodum' when l.localeName != 'ko' => 'Gowun Dodum',
      'NanumPenScript' when l.localeName != 'ko' => 'Nanum Pen Script',
      'JuaText' when l.localeName != 'ko' => 'Jua',
      _ => font.label,
    };
