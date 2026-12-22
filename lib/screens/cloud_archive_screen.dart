import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as cloud;

import '../config/cloud_archive_config.dart';
import '../l10n/app_strings.dart';
import '../services/cloud_account_archive.dart';
import '../state/app_state.dart';
import '../widgets/cloud_account_tag.dart';
import '../widgets/deokive_header_title.dart';
import 'welcome_screen.dart';

const _nicknameKey = 'deokive_nickname';

String? _accountNickname(cloud.User? user) {
  final value = user?.userMetadata?[_nicknameKey];
  return value is String && value.trim().isNotEmpty ? value.trim() : null;
}

String? _accountPhoto(cloud.User user) {
  final photo =
      user.userMetadata?['avatar_url'] ?? user.userMetadata?['picture'];
  var uri = photo is String ? Uri.tryParse(photo.trim()) : null;
  if (uri?.scheme == 'http' && uri!.host.endsWith('.kakaocdn.net')) {
    uri = uri.replace(scheme: 'https');
  }
  return uri?.scheme == 'https' && uri!.host.isNotEmpty && uri.userInfo.isEmpty
      ? uri.toString()
      : null;
}

class CloudArchiveProfileGate extends StatefulWidget {
  const CloudArchiveProfileGate({super.key, required this.child, this.client});

  final Widget child;
  final cloud.SupabaseClient? client;

  @override
  State<CloudArchiveProfileGate> createState() =>
      _CloudArchiveProfileGateState();
}

class _CloudArchiveProfileGateState extends State<CloudArchiveProfileGate> {
  late final cloud.SupabaseClient? _client;
  StreamSubscription<cloud.AuthState>? _subscription;
  cloud.User? _user;
  Future<void>? _opening;

  @override
  void initState() {
    super.initState();
    _client = widget.client ??
        (CloudArchiveConfig.initialized
            ? cloud.Supabase.instance.client
            : null);
    _user = _client?.auth.currentUser;
    _subscription = _client?.auth.onAuthStateChange.listen(
      (_) => _refreshAccount(),
      onError: (Object _, StackTrace __) {},
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _refreshAccount());
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  void _refreshAccount({bool retry = false}) {
    final client = _client;
    if (!mounted || client == null) return;
    final app = context.read<AppState>();
    final next = client.auth.currentUser;
    if (_user?.id != next?.id) {
      app.disconnectCloudAccount();
      _opening = null;
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
    final nickname = _accountNickname(next);
    setState(() {
      _user = next;
      if (next != null && nickname != null && (_opening == null || retry)) {
        _opening = app.connectCloudAccount(
          SupabaseAccountArchiveStore(client, next.id),
          nickname: nickname,
          providerPhoto: _accountPhoto(next),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final client = _client;
    if (_user == null && context.watch<AppState>().isDeviceGuest) {
      return widget.child;
    }
    if (_user == null || client == null) return WelcomeScreen(client: client);
    if (_accountNickname(_user) == null) {
      return CloudArchiveScreen(
        key: ValueKey(_user!.id),
        client: _client,
        isProfileSetup: true,
      );
    }
    return FutureBuilder<void>(
      key: ValueKey(_user!.id),
      future: _opening,
      builder: (context, opening) {
        final l = AppStrings.translations(context);
        if (opening.hasError) {
          return Scaffold(
            appBar: deokiveAppBar(screenTitle: l.cloudAccountTitle),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l.cloudConnectionError),
                    const SizedBox(height: 8),
                    Text(l.cloudConnectionHelp, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => _refreshAccount(retry: true),
                      child: Text(l.retry),
                    ),
                    TextButton(
                      onPressed: () => client.auth.signOut(
                        scope: cloud.SignOutScope.local,
                      ),
                      child: Text(l.cloudSignOut),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        if (opening.connectionState == ConnectionState.done) {
          return widget.child;
        }
        return Scaffold(
          appBar: deokiveAppBar(screenTitle: l.cloudAccountTitle),
          body: const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}

class CloudArchiveScreen extends StatefulWidget {
  const CloudArchiveScreen(
      {super.key, this.client, this.isProfileSetup = false});

  final cloud.SupabaseClient? client;
  final bool isProfileSetup;

  @override
  State<CloudArchiveScreen> createState() => _CloudArchiveScreenState();
}

class _CloudArchiveScreenState extends State<CloudArchiveScreen> {
  final _profileForm = GlobalKey<FormState>();
  String _nickname = '';
  bool _busy = false;

  cloud.SupabaseClient get _client =>
      widget.client ?? cloud.Supabase.instance.client;

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    final l = AppStrings.translations(context);
    setState(() => _busy = true);
    try {
      await action();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l.cloudActionHelp)),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _saveNickname(String userId) async {
    final form = _profileForm.currentState;
    if (form == null || !form.validate()) return;
    form.save();
    if (_client.auth.currentUser?.id != userId) return;
    await _client.auth.updateUser(cloud.UserAttributes(
      data: {_nicknameKey: _nickname},
    ));
  }

  Future<bool> _confirm(String title, String description) async {
    final l = AppStrings.translations(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(description),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.confirm),
          ),
        ],
      ),
    );
    return confirmed == true && mounted;
  }

  void _backupMessage(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _backup(AppState app) async {
    final l = AppStrings.translations(context);
    if (!await _confirm(l.cloudUpload,
        app.hasCloudBackup ? l.cloudReplaceBackup : l.cloudFirstSave)) return;
    await _run(() async {
      final saved = await app.backupCloudAccount();
      _backupMessage(saved ? l.cloudSaved : l.cloudActionError);
    });
  }

  Future<void> _reload(AppState app) async {
    final l = AppStrings.translations(context);
    if (!await _confirm(l.cloudRestorePrompt, l.cloudReplaceDevice)) return;
    await _run(() async {
      final restored = await app.reloadCloudAccount();
      _backupMessage(restored
          ? l.cloudRestored
          : (!app.hasCloudBackup ? l.cloudNoBackup : l.cloudActionError));
    });
  }

  Future<void> _signOut(AppState app) async {
    await app.syncCloudAccount();
    if (app.cloudHasPendingChanges) {
      throw StateError('Some changes are not saved.');
    }
    await _client.auth.signOut(scope: cloud.SignOutScope.local);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final app = context.watch<AppState>();
    final configured = widget.client != null || CloudArchiveConfig.initialized;
    final user = configured ? _client.auth.currentUser : null;
    final nickname = _accountNickname(user);
    final photo = user == null ? null : _accountPhoto(user);
    final status = app.cloudArchiveStatus;
    final statusText = switch (status) {
      CloudArchiveStatus.loading ||
      CloudArchiveStatus.saving =>
        l.cloudSyncSaving,
      CloudArchiveStatus.ready => l.cloudSyncReady,
      CloudArchiveStatus.quota => l.cloudQuotaTitle,
      CloudArchiveStatus.conflict => l.cloudConflictBody,
      CloudArchiveStatus.unavailable => l.cloudSyncPending,
    };

    return Scaffold(
      appBar: deokiveAppBar(
        screenTitle:
            widget.isProfileSetup ? l.cloudCreateProfile : l.cloudAccountTitle,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (_busy) const LinearProgressIndicator(),
          if (user == null)
            Text(configured ? l.login : l.cloudNeedsHttps)
          else if (nickname == null) ...[
            Text(l.cloudCreateProfile,
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Form(
              key: _profileForm,
              child: TextFormField(
                enabled: !_busy,
                maxLength: 20,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(labelText: l.cloudNickname),
                validator: (value) => app.isValidNickname(value ?? '')
                    ? null
                    : l.cloudNicknameHelp,
                onSaved: (value) => _nickname = value?.trim() ?? '',
                onFieldSubmitted: (_) => _run(() => _saveNickname(user.id)),
              ),
            ),
            FilledButton(
              onPressed:
                  _busy ? null : () => _run(() => _saveNickname(user.id)),
              child: Text(l.cloudSaveProfile),
            ),
          ] else ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundImage: photo == null ? null : NetworkImage(photo),
                onBackgroundImageError: photo == null ? null : (_, __) {},
                child: photo == null ? const Icon(Icons.person_outline) : null,
              ),
              title:
                  Text(app.isCloudAccount ? app.currentDisplayName : nickname),
              subtitle: Text(statusText),
            ),
            CloudAccountTag(
              key: ValueKey(user.id),
              client: _client,
              userId: user.id,
              onChanged: app.setCloudAccountTag,
            ),
            if (app.isCloudAccount) ...[
              const SizedBox(height: 16),
              Text(l.cloudBackup,
                  style: Theme.of(context).textTheme.titleMedium),
              if (!app.hasCloudBackup) Text(l.cloudNoBackup),
              const SizedBox(height: 8),
              FilledButton.icon(
                onPressed: _busy ? null : () => _backup(app),
                icon: const Icon(Icons.cloud_upload_outlined),
                label: Text(l.cloudUpload),
              ),
              OutlinedButton.icon(
                onPressed: _busy ? null : () => _reload(app),
                icon: const Icon(Icons.cloud_download_outlined),
                label: Text(l.cloudDownload),
              ),
            ],
            if (status == CloudArchiveStatus.unavailable &&
                app.cloudHasPendingChanges)
              OutlinedButton(
                onPressed: _busy ? null : () => _run(app.syncCloudAccount),
                child: Text(l.retry),
              ),
          ],
          if (user != null)
            TextButton(
              onPressed: _busy ? null : () => _run(() => _signOut(app)),
              child: Text(l.cloudSignOut),
            ),
        ],
      ),
    );
  }
}
