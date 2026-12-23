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

abstract interface class LegacyCloudBackupStore {
  Future<Map<String, dynamic>?> loadLegacyBackup();
}

class SupabaseAccountArchiveStore
    implements CloudAccountArchiveStore, LegacyCloudBackupStore {
  const SupabaseAccountArchiveStore(this.client, this.userId);

  static const _profileKey = 'deokive_profile';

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
    final user = _session.user;
    final rest = _rest;
    final metadata = user.userMetadata?[_profileKey];
    Map<String, dynamic>? data =
        metadata is Map ? Map<String, dynamic>.from(metadata) : null;
    String? accountTag;
    if (data == null) {
      try {
        final oldProfile = await rest
            .from('account_archives')
            .select(
                'profile:archive->profile,profileStyle:archive->profileStyle')
            .eq('user_id', userId)
            .maybeSingle()
            .timeout(const Duration(seconds: 4));
        if (oldProfile != null) data = oldProfile;
      } on Exception {
        // A cached session can still open this device's collection.
      }
    }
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
      data: data,
      tag: accountTag,
    );
  }

  @override
  Future<int> save(Map<String, dynamic> archive, int expectedRevision) async {
    _session;
    await client.auth
        .updateUser(UserAttributes(data: {
          _profileKey: {
            'profile': archive['profile'],
            'profileStyle': archive['profileStyle'],
          },
        }))
        .timeout(const Duration(seconds: 12));
    return 0;
  }

  @override
  Future<Map<String, dynamic>?> loadLegacyBackup() async {
    final row = await _rest
        .from('account_archives')
        .select('archive')
        .eq('user_id', userId)
        .maybeSingle()
        .timeout(const Duration(seconds: 10));
    final archive = row?['archive'];
    if (archive is! Map ||
        archive['backupAvailable'] == false ||
        archive['goodsItems'] is! List) return null;
    return Map<String, dynamic>.from(archive);
  }

  @override
  Future<void> updateNickname(String nickname) async {
    _session;
    await client.auth.updateUser(UserAttributes(
      data: {'deokive_nickname': nickname},
    ));
  }
}
