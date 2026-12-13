import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as cloud;

import '../config/cloud_archive_config.dart';
import '../l10n/generated/app_localizations.dart';
import '../state/app_state.dart';
import '../widgets/cloud_account_tag.dart';

const _nicknameKey = 'deokive_nickname';

String? _accountNickname(cloud.User? user) {
  final value = user?.userMetadata?[_nicknameKey];
  return value is String && value.trim().isNotEmpty ? value.trim() : null;
}

class CloudArchiveProfileGate extends StatelessWidget {
  const CloudArchiveProfileGate({super.key, required this.child, this.client});

  final Widget child;
  final cloud.SupabaseClient? client;

  @override
  Widget build(BuildContext context) {
    if (client == null && !CloudArchiveConfig.configured) return child;
    final activeClient = client ?? cloud.Supabase.instance.client;
    return StreamBuilder<cloud.AuthState>(
      stream: activeClient.auth.onAuthStateChange,
      builder: (context, snapshot) {
        final user = activeClient.auth.currentUser;
        return user != null && _accountNickname(user) == null
            ? CloudArchiveScreen(key: ValueKey(user.id), client: activeClient)
            : child;
      },
    );
  }
}

class _AccountAvatar extends StatelessWidget {
  const _AccountAvatar(this.user);

  final cloud.User user;

  @override
  Widget build(BuildContext context) {
    final metadata = user.userMetadata;
    final photo = metadata?['avatar_url'] ?? metadata?['picture'];
    var uri = photo is String ? Uri.tryParse(photo.trim()) : null;
    if (uri != null &&
        uri.scheme == 'http' &&
        uri.host.endsWith('.kakaocdn.net')) {
      uri = uri.replace(scheme: 'https');
    }
    final image = uri != null && uri.scheme == 'https' && uri.hasAuthority
        ? uri.toString()
        : null;

    return CircleAvatar(
      radius: 22,
      child: image == null
          ? const Icon(Icons.person_outline)
          : ClipOval(
              child: Image.network(
                image,
                width: 44,
                height: 44,
                fit: BoxFit.cover,
                webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                errorBuilder: (_, __, ___) => const Icon(Icons.person_outline),
              ),
            ),
    );
  }
}

class CloudArchiveScreen extends StatefulWidget {
  const CloudArchiveScreen({super.key, this.client, this.authSettingsClient});

  final cloud.SupabaseClient? client;
  final http.Client? authSettingsClient;

  @override
  State<CloudArchiveScreen> createState() => _CloudArchiveScreenState();
}

class _CloudArchiveScreenState extends State<CloudArchiveScreen> {
  final _profileForm = GlobalKey<FormState>();
  String _nickname = '';
  bool _busy = false;
  AppLocalizations get _strings => AppLocalizations.of(context);
  cloud.SupabaseClient get _client =>
      widget.client ?? cloud.Supabase.instance.client;

  Future<bool> _showQuota() => _dialog(
        _strings.cloudQuotaTitle,
        _strings.cloudQuotaBody,
      );

  Future<bool> _dialog(String title, String body,
      {bool confirm = false}) async {
    return await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(title),
            content: Text(body),
            actions: [
              if (confirm)
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext, false),
                  child: Text(_strings.cancel),
                ),
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child:
                    Text(confirm ? _strings.continueAction : _strings.confirm),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } on cloud.PostgrestException catch (error) {
      if (!mounted) return;
      switch (error.code) {
        case 'PT413':
          await _showQuota();
        case 'PT409':
          await _dialog(
            _strings.cloudConflictTitle,
            _strings.cloudConflictBody,
          );
        default:
          await _dialog(
              _strings.cloudConnectionError, _strings.cloudConnectionHelp);
      }
    } catch (_) {
      if (mounted) {
        await _dialog(_strings.cloudActionError, _strings.cloudActionHelp);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _signInWithGoogle() async {
    try {
      final enabled = await CloudArchiveConfig.isGoogleSignInEnabled(
        httpClient: widget.authSettingsClient,
      );
      if (!mounted) return;
      if (enabled) {
        await _signIn(cloud.OAuthProvider.google);
        return;
      }
    } catch (_) {
      // The provider or browser may be temporarily unavailable.
    }
    if (mounted) {
      await _dialog(
          _strings.cloudGoogleUnavailable, _strings.cloudGoogleAlternative);
    }
  }

  Future<void> _signIn(cloud.OAuthProvider provider) async {
    final browser = Uri.base;
    final redirect = Uri(
      scheme: browser.scheme,
      host: browser.host,
      port: browser.hasPort ? browser.port : null,
      path: browser.path,
    );
    final launched = await _client.auth.signInWithOAuth(
      provider,
      redirectTo: redirect.toString(),
    );
    if (!launched) throw StateError('Could not open OAuth provider');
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

  Future<void> _save(String userId) async {
    final appState = context.read<AppState>();
    final current = await _client
        .from('account_archives')
        .select('revision')
        .eq('user_id', userId)
        .maybeSingle();
    if (!mounted) return;
    final revision = (current?['revision'] as num?)?.toInt() ?? 0;
    final confirmed = await _dialog(
      _strings.cloudSavePrompt,
      revision == 0 ? _strings.cloudFirstSave : _strings.cloudReplaceBackup,
      confirm: true,
    );
    if (!mounted || !confirmed || _client.auth.currentUser?.id != userId) {
      return;
    }
    final archive = appState.exportCloudArchive();
    if (utf8.encode(jsonEncode(archive)).length > 256 * 1024) {
      await _showQuota();
      return;
    }
    await _client.rpc('save_account_archive', params: {
      'p_archive': archive,
      'p_expected_revision': revision,
    });
    if (mounted) _notify(_strings.cloudSaved);
  }

  Future<void> _restore(String userId) async {
    final appState = context.read<AppState>();
    final row = await _client
        .from('account_archives')
        .select('archive')
        .eq('user_id', userId)
        .maybeSingle();
    if (!mounted) return;
    if (row == null) {
      await _dialog(_strings.cloudNoBackup, _strings.cloudNoBackupHelp);
      return;
    }
    final confirmed = await _dialog(
      _strings.cloudRestorePrompt,
      _strings.cloudReplaceDevice,
      confirm: true,
    );
    if (!mounted || !confirmed || _client.auth.currentUser?.id != userId) {
      return;
    }
    await appState
        .restoreCloudArchive(Map<String, dynamic>.from(row['archive'] as Map));
    if (mounted) _notify(_strings.cloudRestored);
  }

  void _notify(String message) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(message)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_strings.cloudBackup)),
      body: (widget.client != null || CloudArchiveConfig.configured)
          ? StreamBuilder<cloud.AuthState>(
              stream: _client.auth.onAuthStateChange,
              builder: (context, snapshot) {
                final user = _client.auth.currentUser;
                final nickname = _accountNickname(user);
                return ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    if (_busy) const LinearProgressIndicator(),
                    Text(_strings.cloudIntro),
                    const SizedBox(height: 18),
                    if (user == null) ...[
                      FilledButton(
                        onPressed: _busy
                            ? null
                            : () =>
                                _run(() => _signIn(cloud.OAuthProvider.kakao)),
                        child: Text(_strings.cloudKakao),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton(
                        onPressed: _busy ? null : () => _run(_signInWithGoogle),
                        child: Text(_strings.cloudGoogle),
                      ),
                    ] else if (nickname == null) ...[
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: _AccountAvatar(user),
                        title: Text(_strings.cloudCreateProfile),
                      ),
                      Form(
                        key: _profileForm,
                        child: TextFormField(
                          enabled: !_busy,
                          maxLength: 20,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                              labelText: _strings.cloudNickname),
                          validator: (value) {
                            final valid = context
                                .read<AppState>()
                                .isValidNickname(value ?? '');
                            return valid ? null : _strings.cloudNicknameHelp;
                          },
                          onSaved: (value) => _nickname = value?.trim() ?? '',
                          onFieldSubmitted: (_) =>
                              _run(() => _saveNickname(user.id)),
                        ),
                      ),
                      FilledButton(
                        onPressed: _busy
                            ? null
                            : () => _run(() => _saveNickname(user.id)),
                        child: Text(_strings.cloudSaveProfile),
                      ),
                    ] else ...[
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: _AccountAvatar(user),
                        title: Text(nickname),
                      ),
                      CloudAccountTag(
                        key: ValueKey(user.id),
                        client: _client,
                        userId: user.id,
                      ),
                      const SizedBox(height: 8),
                      FilledButton.icon(
                        onPressed:
                            _busy ? null : () => _run(() => _save(user.id)),
                        icon: const Icon(Icons.cloud_upload_outlined),
                        label: Text(_strings.cloudUpload),
                      ),
                      OutlinedButton.icon(
                        onPressed:
                            _busy ? null : () => _run(() => _restore(user.id)),
                        icon: const Icon(Icons.cloud_download_outlined),
                        label: Text(_strings.cloudDownload),
                      ),
                    ],
                    if (user != null)
                      TextButton(
                        onPressed: _busy
                            ? null
                            : () => _run(
                                  () => _client.auth
                                      .signOut(scope: cloud.SignOutScope.local),
                                ),
                        child: Text(_strings.cloudSignOut),
                      ),
                  ],
                );
              },
            )
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Text(_strings.cloudNeedsHttps),
            ),
    );
  }
}
