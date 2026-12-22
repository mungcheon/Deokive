import 'package:deokive/models/goods_item.dart';
import 'package:deokive/models/home_profile.dart';
import 'package:deokive/screens/home_screen.dart';
import 'package:deokive/screens/badge_screen.dart';
import 'package:deokive/state/app_state.dart';
import 'package:deokive/theme/deokive_palette.dart';
import 'package:deokive/widgets/home_collection.dart';
import 'package:deokive/widgets/showcase_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('empty slots equip only earned badges at the selected position',
      (tester) async {
    final app = AppState();
    app.goodsItems.addAll(
        List.generate(5, (index) => _good('owned-$index', 'Owned $index')));
    await tester.binding.setSurfaceSize(const Size(320, 820));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_testApp(app, home: const BadgeScreen()));
    Finder slot(int index) =>
        find.byKey(ValueKey('equipped-badge-slot-$index'));
    for (final width in [320.0, 600.0]) {
      await tester.binding.setSurfaceSize(Size(width, 820));
      await tester.pumpAndSettle();
      final rects = List.generate(3, (index) => tester.getRect(slot(index)));
      expect(rects[0].width, closeTo(rects[2].width, .1));
      expect(rects.map((rect) => rect.top).toSet(), hasLength(1));
    }
    await tester
        .tap(find.descendant(of: slot(2), matching: find.byType(InkWell)));
    await tester.pumpAndSettle();
    Finder inPicker(String text) => find.descendant(
        of: find.byType(BottomSheet), matching: find.text(text));
    expect(inPicker('갓 태어난 덕후'), findsOneWidget);
    expect(inPicker('두 손도 부족해'), findsNothing);
    await tester.tap(inPicker('갓 태어난 덕후'));
    await tester.pumpAndSettle();
    expect(app.equippedBadgeSlots.map((badge) => badge?.id),
        [null, null, 'count_01']);
    await tester
        .tap(find.descendant(of: slot(0), matching: find.byType(InkWell)));
    await tester.pumpAndSettle();
    expect(inPicker('갓 태어난 덕후'), findsNothing);
    await tester.tap(inPicker('한 손이 부족해'));
    await tester.pumpAndSettle();
    expect(app.equippedBadgeSlots.map((badge) => badge?.id),
        ['count_02', null, 'count_01']);
    await tester.tap(
        find.descendant(of: slot(2), matching: find.byTooltip('배지 장착 해제')));
    await tester.pumpAndSettle();
    expect(app.equippedBadgeSlots.map((badge) => badge?.id),
        ['count_02', null, null]);
    await tester.pumpWidget(_testApp(app));
    await tester.tap(find.descendant(
        of: find.byKey(const ValueKey('home-badge-slot-2')),
        matching: find.byType(InkWell)));
    await tester.pumpAndSettle();
    await tester.tap(inPicker('갓 태어난 덕후'));
    await tester.pumpAndSettle();
    expect(app.equippedBadgeSlots.map((badge) => badge?.id),
        ['count_02', null, 'count_01']);
    expect(tester.takeException(), isNull);
  });

  testWidgets('badge background selection appears in the home showcase',
      (tester) async {
    final app = AppState();
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_testApp(app, home: const BadgeScreen()));
    expect(find.text('배지 전시대 배경'), findsOneWidget);
    expect(find.text('진열장 배경'), findsNothing);
    for (final label in ['린넨', '구름', '꽃잎', '물결', '별빛']) {
      expect(find.text(label), findsOneWidget);
    }
    await tester.tap(find
        .ancestor(of: find.text('린넨'), matching: find.byType(InkWell))
        .last);
    await tester.pumpAndSettle();
    expect(app.selectedShowcaseBgTier, 0);
    await tester.pumpWidget(_testApp(app));
    final profile = find.byType(HomeProfileCard);
    expect(
        find.descendant(
            of: profile,
            matching: find.byWidgetPredicate((widget) =>
                widget is CustomPaint &&
                widget.painter is ShowcaseTierBackgroundPainter &&
                (widget.painter as ShowcaseTierBackgroundPainter).tier == 0)),
        findsOneWidget);
  });

  testWidgets('badge showcase keeps three equal columns as the screen changes',
      (tester) async {
    final app = AppState();
    addTearDown(() => tester.binding.setSurfaceSize(null));
    for (final width in [320.0, 600.0]) {
      await tester.binding.setSurfaceSize(Size(width, 820));
      await tester.pumpWidget(_testApp(app));
      await tester.pumpAndSettle();
      final profile = find.byType(HomeProfileCard);
      final badgeRow = find.descendant(
        of: profile,
        matching: find.byWidgetPredicate((widget) =>
            widget is Row && widget.children.whereType<Expanded>().length == 3),
      );
      expect(badgeRow, findsOneWidget);
      final slots =
          find.descendant(of: badgeRow, matching: find.byType(Expanded));
      final rects = slots
          .evaluate()
          .map((element) => tester.getRect(find.byElementPredicate(
              (candidate) => identical(candidate, element))))
          .toList();
      expect(rects.length, 3);
      expect(rects[0].width, closeTo(rects[1].width, 0.1));
      expect(rects[1].width, closeTo(rects[2].width, 0.1));
      expect(rects.map((rect) => rect.top).toSet(), hasLength(1));
    }
  });

  testWidgets('home DB panel fits on a narrow phone screen', (tester) async {
    final appState = AppState();

    await tester.binding.setSurfaceSize(const Size(320, 720));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(_testApp(appState));

    await tester.scrollUntilVisible(
      find.text('굿즈 DB'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('굿즈 DB'), findsOneWidget);
    expect(find.text('검색해서 내 굿즈함이나 위시리스트에 바로 담기'), findsOneWidget);
    expect(find.text('검색 후 내 굿즈함 또는 위시리스트에 추가할 수 있어요.'), findsNothing);
    expect(find.widgetWithText(FilledButton, 'DB 보기'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('showcase accepts owned goods and supports drag reordering',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final app = AppState();
    app.goodsItems.addAll([
      _good('acrylic', 'Acrylic stand'),
      _good('photo', 'Photo card'),
      _good('wish', 'Wishlist item', wishlist: true),
    ]);
    app.assignShowcaseSlot(0, 'acrylic');
    await tester.pumpWidget(_testApp(app));

    expect(app.homeProfile.slots.length, 6);
    expect(find.text('배지 전시대'), findsOneWidget);

    await tester.longPress(find.text('Acrylic stand'));
    await tester.pumpAndSettle();
    expect(tester.widget<HomeBento>(find.byType(HomeBento)).editing, isTrue);

    await tester.tap(find.bySemanticsLabel('빈 슬롯').first);
    await tester.pumpAndSettle();
    expect(find.text('굿즈 고르기'), findsOneWidget);
    expect(find.text('Wishlist item'), findsNothing);
    await tester.enterText(find.byType(TextField), 'Photo');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Photo card'));
    await tester.pumpAndSettle();
    expect(app.homeProfile.slots.take(2), ['acrylic', 'photo']);

    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Acrylic stand')),
    );
    await tester.pump(const Duration(milliseconds: 600));
    await gesture.moveTo(tester.getCenter(find.text('Photo card')));
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
    expect(app.homeProfile.slots.take(2), ['photo', 'acrylic']);
    expect(tester.takeException(), isNull);
  });

  testWidgets('share sheet prepares the profile and showcase PNG',
      (tester) async {
    final app = AppState();
    app.goodsItems.add(_good('acrylic', 'Acrylic stand'));
    app.assignShowcaseSlot(0, 'acrylic');
    await tester.pumpWidget(_testApp(app));
    await tester.tap(find.byTooltip('프로필 카드 공유'));
    await tester.pumpAndSettle();

    final sheet = find.byType(BottomSheet);
    expect(find.descendant(of: sheet, matching: find.byType(HomeProfileCard)),
        findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.text('Acrylic stand')),
        findsOneWidget);
    final share = find.widgetWithText(FilledButton, '이미지 공유');
    for (var attempt = 0;
        attempt < 20 && tester.widget<FilledButton>(share).onPressed == null;
        attempt++) {
      await tester.runAsync(() => Future<void>.delayed(
            const Duration(milliseconds: 25),
          ));
      await tester.pump();
    }
    expect(tester.widget<FilledButton>(share).onPressed, isNotNull);
    expect(tester.takeException(), isNull);
  });

  test('unlocked profile styles survive serialization and apply without cost',
      () {
    final app = AppState();
    expect(app.applyHomeCosmetic(HomeCosmetic.halo, skinSlot: false), isFalse);
    app.goodsItems.addAll([_good('a', 'A'), _good('b', 'B')]);
    final balance = app.collectionPoints;
    expect(app.applyHomeCosmetic(HomeCosmetic.halo, skinSlot: false), isTrue);
    expect(app.collectionPoints, balance - HomeCosmetic.halo.cost);
    app.applyHomeCosmetic(null, skinSlot: false);
    app.applyHomeCosmetic(HomeCosmetic.halo, skinSlot: false);
    expect(app.collectionPoints, balance - HomeCosmetic.halo.cost);
    app.setFavoriteGenre('Figure');
    app.assignShowcaseSlot(3, 'a');
    final restored = HomeProfile.fromJson(app.homeProfile.toJson());
    expect(restored.frame, HomeCosmetic.halo);
    expect(restored.favoriteGenre, 'Figure');
    expect(restored.slots[3], 'a');
  });

  test('existing five slots carry over to the six-square display', () {
    final restored = HomeProfile.fromJson({
      'slots': ['a', 'b', 'c', 'd', 'e'],
    });
    expect(restored.slots, ['a', 'b', 'c', 'd', 'e', null]);
  });
}

GoodsItem _good(String id, String name, {bool wishlist = false}) =>
    GoodsItem.fromJson({
      'id': id,
      'name': name,
      'category': 'Figure',
      'purchaseState':
          (wishlist ? PurchaseState.wished : PurchaseState.owned).name,
    });

Widget _testApp(AppState app, {Widget home = const HomeScreen()}) {
  final palette = paletteSpecFor(AppPalette.zeroTwoPink);
  return ChangeNotifierProvider.value(
    value: app,
    child: MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: palette.primary),
        extensions: [
          DeokivePalette(
            primary: palette.primary,
            accent: palette.accent,
            background: palette.background,
            text: palette.text,
            softSurface: Colors.white,
          ),
        ],
      ),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: true),
        child: child!,
      ),
      home: home,
    ),
  );
}
