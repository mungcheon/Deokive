import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';

import 'package:deokive/l10n/generated/app_localizations.dart';
import 'package:deokive/models/folder_item.dart';
import 'package:deokive/models/goods_item.dart';
import 'package:deokive/screens/cloud_archive_screen.dart';
import 'package:deokive/screens/device_backup_screen.dart';
import 'package:deokive/screens/welcome_screen.dart';
import 'package:deokive/services/cloud_account_archive.dart';
import 'package:deokive/state/app_state.dart';
import 'package:file_picker/file_picker.dart';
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
    expect(await app.recoverOldCloudBackup(), isTrue);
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

  test(
      'profile syncs, while record files move between devices without Supabase',
      () async {
    final app = AppState(cloudOnly: true);
    final a = _Store('cloud-a', 'Old online backup');
    final b = _Store('cloud-b', null);
    await app.connectCloudAccount(a, nickname: 'First');
    expect(app.displayName, 'First');
    expect(app.tag, '@deokive1');
    expect(app.goodsItems, isEmpty);
    app.addGoods(_good('A purchase').copyWith(
      imageBytesList: [
        Uint8List.fromList([1, 2, 3])
      ],
    ));
    await app.syncCloudAccount();
    expect(a.revisions, isEmpty);
    app.setFavoriteGenre('Animation');
    await app.syncCloudAccount();
    expect(a.lastProfile!.keys, unorderedEquals(['profile', 'profileStyle']));
    expect(a.revisions, [1]);
    expect(app.equipBadgeInSlot(2, 'count_01'), isTrue);
    app.togglePostBookmark('post-1');
    final file = jsonEncode(app.createDeviceBackup());
    expect(file, contains('First'));
    expect(file, isNot(contains('cloud-a')));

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
    await secondDevice
        .restoreDeviceBackup(jsonDecode(file) as Map<String, dynamic>);
    expect(secondDevice.goodsItems.map((item) => item.name), ['A purchase']);
    expect(secondDevice.goodsItems.single.imageBytes, orderedEquals([1, 2, 3]));
    expect(secondDevice.equippedBadgeSlots.map((badge) => badge?.id),
        [null, null, 'count_01']);
    expect(secondDevice.isPostBookmarked('post-1'), isTrue);
    expect(a.revisions, [1]);
    secondDevice.disconnectCloudAccount();
    await secondDevice.connectCloudAccount(a, nickname: 'First');
    expect(secondDevice.goodsItems.single.imageBytes, orderedEquals([1, 2, 3]));
    expect(secondDevice.isPostBookmarked('post-1'), isTrue);
  });

  test('backup moves the profile and records to a new device without login',
      () async {
    final source = AppState(cloudOnly: true);
    await source.connectCloudAccount(_Store('source-account-id', null),
        nickname: 'Collector');
    source.addGoods(_good('Transferred goods'));
    source.setFavoriteGenre('Animation');
    source.avatarHairStyle = 2;
    source.avatarHasHat = true;
    source.setShowcaseBgTier(1);
    expect(
      await source.setProfile(
        name: 'Collector',
        handle: source.tag,
        imageBytes: Uint8List.fromList([4, 5, 6]),
      ),
      isTrue,
    );
    final file = jsonEncode(source.createDeviceBackup());
    expect(file, isNot(contains('source-account-id')));
    expect(file, isNot(contains(source.tag)));
    source.disconnectCloudAccount();

    await Hive.close();
    final second = await Directory(
            '${deviceDirectory.path}${Platform.pathSeparator}device-only')
        .create();
    Hive.init(second.path);
    final destination = AppState(deviceOnly: true);
    expect(await destination.startWithAutoNickname(), isTrue);
    final destinationId = destination.accountId;
    final archive = jsonDecode(file) as Map<String, dynamic>;
    await destination.restoreDeviceBackup(archive);
    expect(destination.authProvider, AuthProviderType.local);
    expect(destination.accountId, destinationId);
    expect(destination.displayName, 'Collector');
    expect(destination.profileImageBytes, orderedEquals([4, 5, 6]));
    expect(destination.avatarHairStyle, 2);
    expect(destination.avatarHasHat, isTrue);
    expect(destination.homeProfile.favoriteGenre, 'Animation');
    expect(destination.selectedShowcaseBgTier, 1);
    expect(destination.goodsItems.single.name, 'Transferred goods');

    final versionOne = <String, dynamic>{
      ...archive,
      'homeProfile': {'slots': (archive['homeProfile'] as Map)['slots']},
    }..remove('deviceProfile');
    await destination.restoreDeviceBackup(versionOne);
    await Hive.close();
    Hive.init(second.path);
    final reopened = AppState(deviceOnly: true);
    expect(await reopened.startWithAutoNickname(), isTrue);
    expect(reopened.displayName, 'Collector');
    expect(reopened.profileImageBytes, orderedEquals([4, 5, 6]));
    expect(reopened.avatarHairStyle, 2);
    expect(reopened.homeProfile.favoriteGenre, 'Animation');
    expect(reopened.selectedShowcaseBgTier, 1);
    expect(reopened.goodsItems.single.name, 'Transferred goods');
  });

  test('a malformed backup leaves current device records intact', () async {
    final app = AppState(cloudOnly: true);
    await app.connectCloudAccount(_Store('new-account', null),
        nickname: 'First');
    app.addGoods(_good('local item'));
    await expectLater(
        app.restoreDeviceBackup({
          ...app.createDeviceBackup(),
          'goodsItems': 'invalid',
        }),
        throwsFormatException);
    expect(app.goodsItems.map((item) => item.name), ['local item']);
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
    final file = app.createDeviceBackup();

    app.reorderFolders(null, 'folder-b', 'folder-a');
    app.reorderGoods('default-folder', 'good-b', 'good-a');
    app.reorderFavorites('good-a', 'good-b');
    app.setFolderSortType(FolderSortType.nameAsc);
    app.setDefaultGoodsSortType(GoodsSortType.nameAsc);
    await app.restoreDeviceBackup(file);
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

  test('legacy backup remains available after a profile write', () async {
    final app = AppState(cloudOnly: true);
    final store = _Store('shared-backup', 'initial backup');
    await app.connectCloudAccount(store, nickname: 'First');
    app.setShowcaseBgTier(0);
    await app.syncCloudAccount();
    expect(app.goodsItems, isEmpty);
    expect(await app.recoverOldCloudBackup(), isTrue);
    expect(app.goodsItems.map((item) => item.name), ['initial backup']);
    expect(app.selectedShowcaseBgTier, 0);
  });

  test('local records can open and transfer when the profile service fails',
      () async {
    final app = AppState(cloudOnly: true);
    final store = _Store('offline-account', null)..unavailable = true;
    await app.connectCloudAccount(store, nickname: 'First');
    expect(app.isCloudAccount, isTrue);
    expect(app.cloudArchiveStatus, CloudArchiveStatus.unavailable);
    app.addGoods(_good('x' * 270000));
    final backup = app.createDeviceBackup();
    expect(jsonEncode(backup).length, greaterThan(256 * 1024));
    await app.restoreDeviceBackup(backup);
    expect(app.goodsItems.single.name.length, 270000);
    expect(store.revisions, isEmpty);
    app.disconnectCloudAccount();
    await app.connectCloudAccount(store, nickname: 'First');
    expect(app.goodsItems.single.name.length, 270000);
  });

  test('guest backup can be imported to a signed-in account', () async {
    final app = AppState(cloudOnly: true);
    expect(await app.startDeviceGuest(), isTrue);
    app.addGoods(_good('guest merch'));
    final file = app.createDeviceBackup();
    final store = _Store('account-receiving-guest-data', null);
    await app.connectCloudAccount(store, nickname: 'Account');
    await app.restoreDeviceBackup(file);
    expect(app.goodsItems.single.name, 'guest merch');
    expect(app.displayName, 'Account');
    expect(store.revisions, isEmpty);
  });

  testWidgets('backup screen saves a file and asks before replacing records',
      (tester) async {
    final app = AppState(cloudOnly: true);
    final picker = _BackupFilePicker();
    FilePicker? previous;
    try {
      previous = FilePicker.platform;
    } catch (_) {
      // The mobile plugin is not registered in the widget runner.
    }
    FilePicker.platform = picker;
    addTearDown(() {
      if (previous != null) FilePicker.platform = previous;
    });
    await tester.runAsync(() async {
      await app.connectCloudAccount(_Store('backup-screen', null),
          nickname: 'Collector');
    });
    await tester.pumpWidget(ChangeNotifierProvider<AppState>.value(
      value: app,
      child: MaterialApp(
        locale: const Locale('ko'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const DeviceBackupScreen(),
      ),
    ));
    await tester.tap(find.text('백업 파일 저장'));
    await tester.pumpAndSettle();
    expect(picker.name, endsWith('.json'));
    expect(jsonDecode(utf8.decode(picker.bytes!))['format'],
        'deokive-device-backup');
    await tester.tap(find.text('백업 파일 불러오기'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('취소'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });
}

GoodsItem _good(String name) => GoodsItem.fromJson({
      'id': name.length > 70 ? 'large' : name,
      'name': name,
      'folderId': 'default-folder',
    });

class _Store implements CloudAccountArchiveStore, LegacyCloudBackupStore {
  _Store(this.userId, this.name) : _savedRevision = name == null ? 0 : 1;

  @override
  final String userId;
  final String? name;
  final revisions = <int>[];
  Map<String, dynamic>? lastProfile;
  int _savedRevision;
  bool unavailable = false;

  @override
  Future<CloudAccountArchive> load() async {
    if (unavailable) throw Exception('Profile storage unavailable');
    return CloudAccountArchive(
        revision: _savedRevision, tag: 'deokive1', data: lastProfile);
  }

  @override
  Future<Map<String, dynamic>?> loadLegacyBackup() async => name == null
      ? null
      : {
          'version': 1,
          'folders': [],
          'goodsItems': [_good(name!).toJson()],
          'calendarEvents': [],
        };

  @override
  Future<int> save(Map<String, dynamic> archive, int expectedRevision) async {
    revisions.add(expectedRevision);
    if (expectedRevision != _savedRevision) {
      throw const cloud.PostgrestException(
          message: 'Revision conflict', code: 'PT409');
    }
    lastProfile = archive;
    return ++_savedRevision;
  }

  @override
  Future<void> updateNickname(String nickname) async {}
}

class _BackupFilePicker extends FilePicker {
  Uint8List? bytes;
  String? name;

  @override
  Future<String?> saveFile({
    String? dialogTitle,
    String? fileName,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Uint8List? bytes,
    bool lockParentWindow = false,
  }) async {
    this.bytes = bytes;
    name = fileName;
    return fileName;
  }

  @override
  Future<FilePickerResult?> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    bool allowCompression = false,
    int compressionQuality = 0,
    bool allowMultiple = false,
    bool withData = false,
    bool withReadStream = false,
    bool lockParentWindow = false,
    bool readSequential = false,
  }) async =>
      FilePickerResult([
        PlatformFile(name: name!, size: bytes!.length, bytes: bytes),
      ]);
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
