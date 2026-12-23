import 'package:deokive/data/board_posts.dart';
import 'package:deokive/data/information_feed.dart';
import 'package:deokive/data/raid_map_places.dart';
import 'package:deokive/l10n/generated/app_localizations.dart';
import 'package:deokive/models/folder_item.dart';
import 'package:deokive/models/goods_item.dart';
import 'package:deokive/screens/board_screen.dart';
import 'package:deokive/screens/folders_screen.dart';
import 'package:deokive/screens/ledger_screen.dart';
import 'package:deokive/screens/raid_map_screen.dart';
import 'package:deokive/screens/raid_screen.dart';
import 'package:deokive/state/app_state.dart';
import 'package:deokive/theme/deokive_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets(
      'custom sort moves folders and goods by long press in grid and list',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final app = AppState();
    app.folders.addAll([
      const FolderItem(
          id: 'folder-a',
          name: 'Alpha',
          icon: Icons.folder,
          color: Colors.pink),
      const FolderItem(
          id: 'folder-b', name: 'Beta', icon: Icons.folder, color: Colors.pink),
    ]);
    app.goodsItems.addAll([
      _good('a', 'folder-a', '굿즈 A', null),
      _good('other', 'folder-b', '다른 굿즈', null),
      _good('b', 'folder-a', '굿즈 B', null),
    ]);
    await tester.pumpWidget(_app(app, const FoldersScreen(), localized: true));
    await tester.tap(find.text('이름순'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('커스텀'));
    await tester.pumpAndSettle();

    Future<void> move(String from, String to) async {
      final fromFinder = find.byKey(ValueKey(from));
      final toFinder = find.byKey(ValueKey(to));
      final gesture = await tester.startGesture(tester.getCenter(fromFinder));
      await tester.pump(const Duration(milliseconds: 600));
      await gesture.moveTo(tester.getCenter(toFinder));
      await tester.pump();
      await gesture.up();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }

    await move('manual-folder-folder-a', 'manual-folder-folder-b');
    expect(app.folders.map((folder) => folder.id), ['folder-b', 'folder-a']);
    await tester.tap(find.text('Alpha'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('정렬'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('커스텀'));
    await tester.pumpAndSettle();
    await move('manual-goods-a', 'manual-goods-b');
    expect(app.goodsForFolder('folder-a').map((item) => item.id), ['b', 'a']);
    expect(app.goodsForFolder('folder-b').single.id, 'other');
    await tester.tap(find.byTooltip('목록형 보기'));
    await tester.pumpAndSettle();
    await move('manual-goods-b', 'manual-goods-a');
    expect(app.goodsForFolder('folder-a').map((item) => item.id), ['a', 'b']);
    final archive = app.createDeviceBackup();
    expect(archive['sorting'], containsPair('folders', 'custom'));
    expect(archive['sorting'], containsPair('goods', 'custom'));
  });

  test('Google map embeds region and venue coordinates with or without a key',
      () {
    for (final region in RaidMapRegion.values) {
      final uri = raidGoogleMapUri(region, null, apiKey: '');
      expect(uri.host, 'www.google.com');
      expect(uri.path, '/maps');
      expect(uri.queryParameters['output'], 'embed');
      expect(uri.queryParameters['q'],
          '${region.center.latitude},${region.center.longitude}');
    }
    final place = raidMapPlaces.first;
    final point = '${place.point.latitude},${place.point.longitude}';
    final withoutKey = raidGoogleMapUri(place.region, place, apiKey: '');
    expect(withoutKey.queryParameters['q'], point);
    expect(withoutKey.queryParameters['z'], '17');
    final withKey = raidGoogleMapUri(place.region, place, apiKey: 'example');
    expect(withKey.path, '/maps/embed/v1/place');
    expect(withKey.queryParameters['q'], point);
    expect(raidGoogleMapUri(place.region, null, apiKey: 'example').path,
        '/maps/embed/v1/view');
  });

  testWidgets(
      'information separates notices and searches post text without counters',
      (tester) async {
    final app = AppState();
    app.boardPosts.addAll([
      _post('news-one', '피카츄 소식', BoardPostTag.info,
          content: '포켓몬 신상품', day: 2),
      _post('news-two', '치이카와 소식', BoardPostTag.info),
      _post('news-three', '이전 포켓몬 소식', BoardPostTag.info),
      _post('notice', '운영 공지', BoardPostTag.notice),
      _post('legacy', '기존 일반 게시글', BoardPostTag.general),
    ]);
    await tester.pumpWidget(_app(app, const InformationScreen()));

    expect(find.text('운영 공지'), findsNothing);
    expect(find.text('기존 일반 게시글'), findsNothing);
    expect(find.byIcon(Icons.visibility_outlined), findsNothing);
    expect(find.byIcon(Icons.favorite_border_rounded), findsNothing);
    expect(find.byType(RefreshIndicator), findsOneWidget);
    expect(find.byType(ActionChip), findsNothing);
    await tester.enterText(find.byType(TextField), '포켓몬');
    await tester.pumpAndSettle();
    expect(find.text('피카츄 소식'), findsOneWidget);
    expect(find.text('치이카와 소식'), findsNothing);
    await tester.tap(find.byTooltip('정렬'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('오래된 순'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.text('이전 포켓몬 소식')).dy,
        lessThan(tester.getTopLeft(find.text('피카츄 소식')).dy));
    await tester.tap(find.text('피카츄 소식'));
    await tester.pumpAndSettle();
    expect(app.boardPosts.first.viewCount, 0);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('공지'));
    await tester.pumpAndSettle();
    expect(find.text('운영 공지'), findsOneWidget);
    expect(find.text('피카츄 소식'), findsNothing);
    await tester.tap(find.text('정보'));
    await tester.pumpAndSettle();
    app.togglePostBookmark('news-one');
    await tester.tap(find.text('정보 저장소'));
    await tester.pumpAndSettle();
    expect(find.text('피카츄 소식'), findsOneWidget);
    expect(find.text('치이카와 소식'), findsNothing);
  });

  test('public feed recognizes both categories and safe images', () {
    final posts = parsePublishedInformation('''
    {"version":1,"posts":[
      {"id":"notice","title":"Notice","content":"Body","category":"notice","publishedAt":"2026-12-14",
       "imageUrl":"assets/info_images/banner.webp"},
      {"id":"pokemon","title":"News","content":"Body","category":"info","publishedAt":"2026-12-14",
       "sourceUrl":"https://example.com/news","hashtags":["#포켓몬","포켓몬"],
       "imageUrl":"https://example.com/photo.webp"},
      {"id":"forged","title":"Ignored","content":"Body","category":"general","publishedAt":"2026-12-14"}
    ]}
    ''');
    expect(posts.map((post) => post.tag),
        [BoardPostTag.notice, BoardPostTag.info]);
    expect(posts.first.imageUrl, 'assets/info_images/banner.webp');
    expect(posts.last.toJson(), isNot(contains('hashtags')));
    expect(posts.last.imageUrl, 'https://example.com/photo.webp');
    expect(publicInformationImage('assets/info_images/../private.png'), isNull);
  });

  testWidgets('the raid map offers Google Maps and keeps the selected region',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester
        .pumpWidget(_app(AppState(), const RaidScreen(), localized: true));
    final googleMapsLink = find.text('Google 지도에서 열기');
    expect(googleMapsLink, findsNothing);
    await tester.tap(find.text('지도'));
    await tester.pumpAndSettle();
    expect(googleMapsLink, findsOneWidget);
    expect(find.text('OpenStreetMap'), findsNothing);
    expect(find.text('애니메이트 홍대'), findsOneWidget);
    await tester.tap(find.text('일본'));
    await tester.pumpAndSettle();
    final japanPlace = find.text('アニメイト池袋本店');
    expect(japanPlace, findsOneWidget);
    expect(find.text('애니메이트 홍대'), findsNothing);
    await tester.tap(find.text('캘린더'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('지도'));
    await tester.pumpAndSettle();
    expect(japanPlace, findsOneWidget);
    await tester.tap(japanPlace);
    await tester.pumpAndSettle();
    expect(
        find.descendant(of: find.byType(BottomSheet), matching: googleMapsLink),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'folder ledger groups purchases by date within the selected folder',
      (tester) async {
    final app = AppState();
    app.folders.addAll([
      const FolderItem(
          id: 'parent',
          name: '보관장',
          icon: Icons.folder,
          color: Colors.pink,
          isGroup: true),
      const FolderItem(
          id: 'child',
          name: '피규어',
          icon: Icons.folder,
          color: Colors.pink,
          parentId: 'parent'),
    ]);
    app.goodsItems.addAll([
      _good('first', 'child', '포함된 구매', '2026-12-14'),
      _good('second', 'parent', '날짜 없는 구매', null),
      _good('third', 'other', '다른 폴더 구매', '2026-12-15'),
      _good('wish', 'parent', '위시리스트', '2026-12-16', wished: true),
    ]);
    await tester.pumpWidget(_app(app, const LedgerScreen(folderId: 'parent')));
    expect(find.text('포함된 구매'), findsOneWidget);
    expect(find.text('다른 폴더 구매'), findsNothing);
    expect(find.text('위시리스트'), findsNothing);
    expect(find.text('구매일 미입력'), findsOneWidget);
    expect(find.text('날짜 없는 구매'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
  });
}

Widget _app(AppState state, Widget home, {bool localized = false}) =>
    ChangeNotifierProvider.value(
      value: state,
      child: MaterialApp(
        locale: localized ? const Locale('ko') : null,
        localizationsDelegates:
            localized ? AppLocalizations.localizationsDelegates : null,
        supportedLocales: localized
            ? AppLocalizations.supportedLocales
            : const [Locale('en')],
        theme: ThemeData(extensions: [
          DeokivePalette(
            primary: Colors.pink.shade300,
            accent: Colors.pink.shade100,
            background: Colors.white,
            softSurface: Colors.pink.shade50,
            text: Colors.black87,
          ),
        ]),
        home: home,
      ),
    );

BoardPost _post(String id, String title, BoardPostTag tag,
        {String content = '본문', int day = 1}) =>
    BoardPost(
        id: id,
        tag: tag,
        title: title,
        summary: '',
        content: content,
        date: DateTime(2026, 12, day));

GoodsItem _good(String id, String folder, String name, String? date,
        {bool wished = false}) =>
    GoodsItem.fromJson({
      'id': id,
      'folderId': folder,
      'name': name,
      'purchaseDate': date,
      'paidPrice': 5000,
      'quantity': 2,
      'purchaseState': wished ? 'wished' : 'owned',
    });
