import 'dart:async';
import 'dart:io';

import 'package:deokive/l10n/generated/app_localizations.dart';
import 'package:deokive/models/folder_item.dart';
import 'package:deokive/models/goods_item.dart';
import 'package:deokive/screens/cloud_archive_screen.dart';
import 'package:deokive/screens/welcome_screen.dart';
import 'package:deokive/services/cloud_account_archive.dart';
import 'package:deokive/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as cloud;

void main() {
  late Directory deviceDirectory;
  setUp(() async {
    deviceDirectory = await Directory.systemTemp.createTemp('deokive-backup-');
    Hive.init(deviceDirectory.path);
  });
  tearDown(() async {
    await Hive.close();
    await deviceDirectory.delete(recursive: true);
  });

  testWidgets('the welcome screen offers accounts and device guest sign-in',
      (tester) async {
    final app = AppState(cloudOnly: true)..isLoggedIn = true;

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: app,
        child: MaterialApp(
          locale: const Locale('ko'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: CloudArchiveProfileGate(
            client: _SignedOutClient(),
            child: const Scaffold(body: Text('Account archive')),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(find.text('카카오로 계속하기'), findsOneWidget);
    expect(find.text('Google로 계속하기'), findsOneWidget);
    expect(find.text('이 기기에서 계속'), findsNothing);
    expect(find.text('이 기기에서 게스트로 시작하기'), findsOneWidget);
    expect(tester.getTopLeft(find.text('이 기기에서 게스트로 시작하기')).dy,
        greaterThan(tester.getTopLeft(find.text('Google로 계속하기')).dy));
    expect(find.text('Account archive'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test('guest records survive a switch through a cloud account', () async {
    final box = await Hive.openBox('deokive_storage');
    await box.putAll({
      'device_id': 'guest-fixture',
      'device_nickname': 'Collector',
      'account_data_local_guest-fixture': {
        'goodsItems': [_good('device merch').toJson()],
      },
      'board_bookmarked_posts': ['device-bookmark'],
    });
    final app = AppState(cloudOnly: true);
    expect(await app.startDeviceGuest(), isTrue);
    expect(app.isDeviceGuest, isTrue);
    expect(app.goodsItems.map((item) => item.name), ['device merch']);
    expect(app.isPostBookmarked('device-bookmark'), isTrue);
    app.addGoods(_good('guest addition'));
    final account = _Store('cloud-guest-test', 'cloud merch');
    await app.connectCloudAccount(account, nickname: 'Account');
    expect(app.isDeviceGuest, isFalse);
    expect(app.goodsItems, isEmpty);
    expect(await app.reloadCloudAccount(), isTrue);
    expect(app.goodsItems.map((item) => item.name), ['cloud merch']);
    expect(app.isPostBookmarked('device-bookmark'), isFalse);
    app.disconnectCloudAccount();
    expect(await app.startDeviceGuest(), isTrue);
    expect(app.goodsItems.map((item) => item.name),
        ['device merch', 'guest addition']);
    expect(app.isPostBookmarked('device-bookmark'), isTrue);
  });

  test('device sign-in reads and preserves previously stored records',
      () async {
    final box = await Hive.openBox('deokive_storage');
    await box.putAll({
      'device_id': 'fixture',
      'last_device_nickname': 'Collector',
      'account_data_local_fixture': {
        'goodsItems': [_good('previous merch').toJson()],
      },
    });
    final app = AppState(deviceOnly: true);
    expect(await app.startWithAutoNickname(), isTrue);
    expect(app.authProvider, AuthProviderType.local);
    expect(app.displayName, 'Collector');
    expect(app.goodsItems.map((item) => item.name), ['previous merch']);
    expect(box.get('account_data_local_fixture').toString(),
        contains('previous merch'));
  });

  test('profile syncs while records require an explicit backup and restore',
      () async {
    final app = AppState(cloudOnly: true);
    final a = _Store('cloud-a', 'A');
    final b = _Store('cloud-b', 'B');
    await app.connectCloudAccount(a, nickname: 'First');
    expect(app.displayName, 'First');
    expect(app.tag, '@deokive1');
    expect(app.goodsItems, isEmpty);
    app.addGoods(_good('A purchase'));
    await app.syncCloudAccount();
    expect(a.revisions, isEmpty);
    app.setFavoriteGenre('Animation');
    await app.syncCloudAccount();
    expect(a.savedNames, ['A']);
    expect(a.revisions, [1]);
    expect(app.equipBadgeInSlot(2, 'count_01'), isTrue);
    expect(await app.backupCloudAccount(), isTrue);
    expect(a.savedNames, ['A purchase']);
    await app.connectCloudAccount(b, nickname: 'Second');
    expect(app.goodsItems, isEmpty);
    await app.connectCloudAccount(a, nickname: 'First');
    expect(app.goodsItems.map((item) => item.name), ['A purchase']);
    app.disconnectCloudAccount();

    await Hive.close();
    final newDevice = await Directory(
            '${deviceDirectory.path}${Platform.pathSeparator}second')
        .create();
    Hive.init(newDevice.path);
    final secondDevice = AppState(cloudOnly: true);
    await secondDevice.connectCloudAccount(a, nickname: 'First');
    expect(secondDevice.homeProfile.favoriteGenre, 'Animation');
    expect(secondDevice.goodsItems, isEmpty);
    expect(await secondDevice.reloadCloudAccount(), isTrue);
    expect(secondDevice.goodsItems.map((item) => item.name), ['A purchase']);
    expect(secondDevice.equippedBadgeSlots.map((badge) => badge?.id),
        [null, null, 'count_01']);
  });

  test('a profile-only archive is not treated as a backup', () async {
    final app = AppState(cloudOnly: true);
    final store = _Store('new-account', null);
    await app.connectCloudAccount(store, nickname: 'First');
    app.addGoods(_good('local item'));
    app.setFavoriteGenre('Animation');
    await app.syncCloudAccount();
    expect(app.hasCloudBackup, isFalse);
    expect(await app.reloadCloudAccount(), isFalse);
    expect(app.goodsItems.map((item) => item.name), ['local item']);
    expect(await app.backupCloudAccount(), isTrue);
    expect(app.hasCloudBackup, isTrue);
    expect(store.savedNames, ['local item']);
  });

  test('manual folder, goods and favorite order survive backup restore',
      () async {
    final app = AppState(cloudOnly: true);
    await app.connectCloudAccount(_Store('sorting-account', null),
        nickname: 'Collector');
    app.addFolder(const FolderItem(
        id: 'folder-a', name: 'A', icon: Icons.folder, color: Colors.pink));
    app.addFolder(const FolderItem(
        id: 'folder-b', name: 'B', icon: Icons.folder, color: Colors.pink));
    app.addGoodsBatch([
      _good('good-a').copyWith(isFavorite: true),
      _good('good-b').copyWith(isFavorite: true),
    ]);
    app.setFolderSortType(FolderSortType.custom);
    app.setDefaultGoodsSortType(GoodsSortType.custom);
    app.reorderFolders(null, 'folder-a', 'folder-b');
    app.reorderGoods('default-folder', 'good-a', 'good-b');
    app.reorderFavorites('good-b', 'good-a');
    expect(await app.backupCloudAccount(), isTrue);

    app.reorderFolders(null, 'folder-b', 'folder-a');
    app.reorderGoods('default-folder', 'good-b', 'good-a');
    app.reorderFavorites('good-a', 'good-b');
    app.setFolderSortType(FolderSortType.nameAsc);
    app.setDefaultGoodsSortType(GoodsSortType.nameAsc);
    expect(await app.reloadCloudAccount(), isTrue);
    expect(app.folderSortType, FolderSortType.custom);
    expect(app.defaultGoodsSortType, GoodsSortType.custom);
    expect(
        app.folders
            .where((folder) => folder.id.startsWith('folder-'))
            .map((folder) => folder.id),
        ['folder-b', 'folder-a']);
    expect(app.goodsForFolder('default-folder').map((item) => item.id),
        ['good-b', 'good-a']);
    expect(app.favoriteGoods().map((item) => item.id), ['good-a', 'good-b']);
  });

  test('profile edits preserve a backup that another device just updated',
      () async {
    final app = AppState(cloudOnly: true);
    final store = _Store('shared-backup', 'initial backup');
    await app.connectCloudAccount(store, nickname: 'First');
    await store.save({
      'version': 1,
      'backupAvailable': true,
      'goodsItems': [_good('new remote backup').toJson()],
    }, 1);
    app.setShowcaseBgTier(0);
    await app.syncCloudAccount();
    expect(store.savedNames, ['new remote backup']);
    expect(app.goodsItems, isEmpty);
    app.disconnectCloudAccount();
    await app.connectCloudAccount(store, nickname: 'First');
    expect(app.selectedShowcaseBgTier, 0);
    expect(app.goodsItems, isEmpty);
    expect(await app.reloadCloudAccount(), isTrue);
    expect(app.goodsItems.map((item) => item.name), ['new remote backup']);
  });

  test('a late manual backup cannot alter the next account', () async {
    final app = AppState(cloudOnly: true);
    final a = _Store('cloud-a', 'A')..delayed = Completer<int>();
    final b = _Store('cloud-b', 'B');
    await app.connectCloudAccount(a, nickname: 'First');
    app.addGoods(_good('pending A'));
    final oldWrite = app.backupCloudAccount();
    await a.saveStarted.future;
    await app.connectCloudAccount(b, nickname: 'Second');
    a.delayed!.complete(2);
    await oldWrite;
    app.addGoods(_good('only B'));
    expect(await app.backupCloudAccount(), isTrue);
    expect(b.savedNames, ['only B']);
    expect(b.revisions, [1]);
  });

  test('backup quota leaves local records and previous backup intact',
      () async {
    final app = AppState(cloudOnly: true);
    final store = _Store('cloud-a', 'A');
    await app.connectCloudAccount(store, nickname: 'First');
    app.addGoods(_good('x' * 270000));
    expect(await app.backupCloudAccount(), isFalse);
    expect(app.cloudArchiveStatus, CloudArchiveStatus.quota);
    expect(app.goodsItems.single.name.length, 270000);
    expect(store.revisions, isEmpty);
    expect(app.cloudHasPendingChanges, isFalse);
    expect(await app.reloadCloudAccount(), isTrue);
    expect(app.goodsItems.map((item) => item.name), ['A']);
  });

  test('manual backup conflict never silently overwrites the server', () async {
    final app = AppState(cloudOnly: true);
    final store = _Store('cloud-a', 'A')..rejectConflict = true;
    await app.connectCloudAccount(store, nickname: 'First');
    app.addGoods(_good('client only'));
    expect(await app.backupCloudAccount(), isFalse);
    expect(app.cloudArchiveStatus, CloudArchiveStatus.conflict);
    expect(app.goodsItems.map((item) => item.name), ['client only']);
    expect(app.cloudHasPendingChanges, isFalse);
    await app.syncCloudAccount();
    expect(store.revisions, [1]);
    expect(await app.reloadCloudAccount(), isTrue);
    expect(app.goodsItems.map((item) => item.name), ['A']);
  });
}

GoodsItem _good(String name) => GoodsItem.fromJson({
      'id': name.length > 70 ? 'large' : name,
      'name': name,
      'folderId': 'default-folder',
    });

class _Store implements CloudAccountArchiveStore {
  _Store(this.userId, this.name) : _savedRevision = name == null ? 0 : 1;

  @override
  final String userId;
  final String? name;
  final revisions = <int>[];
  List<String>? savedNames;
  Map<String, dynamic>? _savedArchive;
  int _savedRevision;
  final saveStarted = Completer<void>();
  Completer<int>? delayed;
  bool rejectConflict = false;

  @override
  Future<CloudAccountArchive> load() async => CloudAccountArchive(
        revision: _savedRevision,
        tag: 'deokive1',
        data: _savedArchive ??
            (name == null
                ? null
                : {
                    'version': 1,
                    'folders': [],
                    'goodsItems': [_good(name!).toJson()],
                    'calendarEvents': [],
                  }),
      );

  @override
  Future<int> save(Map<String, dynamic> archive, int expectedRevision) async {
    revisions.add(expectedRevision);
    if (!saveStarted.isCompleted) saveStarted.complete();
    if (rejectConflict || expectedRevision != _savedRevision) {
      throw const cloud.PostgrestException(
          message: 'Revision conflict', code: 'PT409');
    }
    final goods = (archive['goodsItems'] as List<dynamic>?) ?? [];
    savedNames = goods.map((item) => (item as Map)['name'] as String).toList();
    _savedRevision = await delayed?.future ?? expectedRevision + 1;
    _savedArchive = archive;
    return _savedRevision;
  }

  @override
  Future<void> updateNickname(String nickname) async {}
}

class _SignedOutClient extends Fake implements cloud.SupabaseClient {
  @override
  final cloud.GoTrueClient auth = _SignedOutAuth();
}

class _SignedOutAuth extends Fake implements cloud.GoTrueClient {
  @override
  cloud.User? get currentUser => null;

  @override
  Stream<cloud.AuthState> get onAuthStateChange => const Stream.empty();
}
