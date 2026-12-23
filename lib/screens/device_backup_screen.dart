import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/generated/app_localizations.dart';
import '../state/app_state.dart';
import '../widgets/deokive_header_title.dart';

class DeviceBackupScreen extends StatefulWidget {
  const DeviceBackupScreen({super.key});

  @override
  State<DeviceBackupScreen> createState() => _DeviceBackupScreenState();
}

class _DeviceBackupScreenState extends State<DeviceBackupScreen> {
  bool _busy = false;

  void _message(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    final l = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      await action();
    } on FormatException {
      _message(l.deviceBackupInvalidFile);
    } catch (_) {
      _message(l.deviceBackupError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export(AppState app, {required bool share}) async {
    final l = AppLocalizations.of(context);
    final stamp =
        DateTime.now().toIso8601String().replaceAll(RegExp(r'[:.]'), '-');
    final name = 'deokive-backup-$stamp.json';
    final bytes = utf8.encode(jsonEncode(app.createDeviceBackup()));
    if (share) {
      final renderBox = context.findRenderObject() as RenderBox?;
      await Share.shareXFiles(
        [XFile.fromData(bytes, name: name, mimeType: 'application/json')],
        fileNameOverrides: [name],
        sharePositionOrigin: renderBox == null
            ? null
            : renderBox.localToGlobal(Offset.zero) & renderBox.size,
      );
      return;
    }
    final path = await FilePicker.platform.saveFile(
      fileName: name,
      type: FileType.custom,
      allowedExtensions: ['json'],
      bytes: bytes,
    );
    if (kIsWeb || path != null) _message(l.deviceBackupFileSaved);
  }

  Future<bool> _confirmRestore() async {
    if (!mounted) return false;
    final l = AppLocalizations.of(context);
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(l.deviceBackupRestore),
            content: Text(l.deviceBackupReplace),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(l.cancel)),
              FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(l.confirm)),
            ],
          ),
        ) ==
        true;
  }

  Future<void> _import(AppState app) async {
    final l = AppLocalizations.of(context);
    final account = app.accountId;
    final provider = app.authProvider;
    final selected = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
      withData: true,
    );
    if (selected == null || !mounted) return;
    final bytes = selected.files.single.bytes;
    if (bytes == null) throw const FormatException('Missing backup file');
    final data = jsonDecode(utf8.decode(bytes));
    if (data is! Map<String, dynamic> ||
        data['format'] != 'deokive-device-backup' ||
        data['version'] != 1) {
      throw const FormatException('Unrecognized backup file');
    }
    if (!await _confirmRestore() || !mounted) return;
    if (app.accountId != account || app.authProvider != provider) {
      throw StateError('The account has changed.');
    }
    await app.restoreDeviceBackup(data);
    _message(l.cloudRestored);
  }

  Future<void> _recover(AppState app) async {
    final l = AppLocalizations.of(context);
    if (!await _confirmRestore() || !mounted) return;
    final restored = await app.recoverOldCloudBackup();
    _message(restored ? l.cloudRestored : l.cloudNoBackup);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final app = context.watch<AppState>();
    return Scaffold(
      appBar: deokiveAppBar(screenTitle: l.deviceBackupTitle),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (_busy) const LinearProgressIndicator(),
          Text(l.deviceBackupDescription),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed:
                _busy ? null : () => _run(() => _export(app, share: false)),
            icon: const Icon(Icons.download_rounded),
            label: Text(l.deviceBackupSave),
          ),
          OutlinedButton.icon(
            onPressed:
                _busy ? null : () => _run(() => _export(app, share: true)),
            icon: const Icon(Icons.ios_share),
            label: Text(l.deviceBackupShare),
          ),
          OutlinedButton.icon(
            onPressed: _busy ? null : () => _run(() => _import(app)),
            icon: const Icon(Icons.file_open_outlined),
            label: Text(l.deviceBackupRestore),
          ),
          if (app.canRecoverOldCloudBackup)
            TextButton(
              onPressed: _busy ? null : () => _run(() => _recover(app)),
              child: Text(l.deviceBackupRecoverLegacy),
            ),
        ],
      ),
    );
  }
}
