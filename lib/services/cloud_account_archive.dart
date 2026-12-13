import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/cloud_archive_config.dart';

enum CloudArchiveStatus { loading, ready, saving, quota, conflict, unavailable }

class CloudAccountArchive {
  const CloudAccountArchive({this.revision = 0, this.data, this.tag});

  final int revision;
  final Map<String, dynamic>? data;
  final String? tag;
}

abstract interface class CloudAccountArchiveStore {
  String get userId;

  Future<CloudAccountArchive> load();
  Future<int> save(Map<String, dynamic> archive, int expectedRevision);
  Future<void> updateNickname(String nickname);
}

class SupabaseAccountArchiveStore implements CloudAccountArchiveStore {
  const SupabaseAccountArchiveStore(this.client, this.userId);

  final SupabaseClient client;
  @override
  final String userId;

  Session get _session {
    final session = client.auth.currentSession;
    if (session == null || session.user.id != userId) {
      throw StateError('The account session has changed.');
    }
    return session;
  }

  PostgrestClient get _rest =>
      CloudArchiveConfig.accountRest(_session.accessToken);

  @override
  Future<CloudAccountArchive> load() async {
    final rest = _rest;
    final row = await rest
        .from('account_archives')
        .select('archive, revision')
        .eq('user_id', userId)
        .maybeSingle()
        .timeout(const Duration(seconds: 10));
    String? accountTag;
    try {
      final profile = await rest
          .from('account_profiles')
          .select('tag')
          .eq('user_id', userId)
          .maybeSingle()
          .timeout(const Duration(seconds: 4));
      accountTag = profile?['tag'] as String?;
    } on Exception {
      // Older databases can have archives before the tag migration is applied.
    }
    return CloudAccountArchive(
      revision: (row?['revision'] as num?)?.toInt() ?? 0,
      data:
          row == null ? null : Map<String, dynamic>.from(row['archive'] as Map),
      tag: accountTag,
    );
  }

  @override
  Future<int> save(Map<String, dynamic> archive, int expectedRevision) async {
    // Pin this request to this user's access token even if the app signs
    // out or switches to another account while the request is in flight.
    final value = await _rest.rpc<num>('save_account_archive', params: {
      'p_archive': archive,
      'p_expected_revision': expectedRevision,
    }).timeout(const Duration(seconds: 12));
    return value.toInt();
  }

  @override
  Future<void> updateNickname(String nickname) async {
    _session;
    await client.auth.updateUser(UserAttributes(
      data: {'deokive_nickname': nickname},
    ));
  }
}
