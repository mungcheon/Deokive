import 'package:deokive/data/catalog/all.dart';
import 'package:deokive/l10n/generated/app_localizations.dart';
import 'package:deokive/models/folder_item.dart';
import 'package:deokive/models/goods_catalog_entry.dart';
import 'package:deokive/screens/catalog_database_screen.dart';
import 'package:deokive/state/app_state.dart';
import 'package:deokive/theme/deokive_palette.dart';
import 'package:deokive/utils/catalog_goods_importer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  Future<void> expectAddNoticeToExpire(WidgetTester tester) async {
    final notice = find.byType(SnackBar);
    expect(tester.widget<SnackBar>(notice).duration, const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SnackBarAction), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(notice, findsNothing);
  }

  testWidgets('categories cycle through include, exclude and clear with search',
      (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider<AppState>.value(
      value: _FilterCatalogState(),
      child: MaterialApp(
        locale: const Locale('ko'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: const [
          DeokivePalette(
            primary: Colors.blue,
            accent: Colors.pink,
            background: Colors.white,
            text: Colors.black,
            softSurface: Colors.white,
          )
        ]),
        home: const CatalogDatabaseScreen(),
      ),
    ));
    Future<void> tapFilter(String label) async {
      final chip = find.widgetWithText(ActionChip, label);
      await tester.tap(chip);
      await tester.pumpAndSettle();
    }

    await tapFilter('가방');
    expect(find.text('에코백'), findsOneWidget);
    expect(find.text('포토카드'), findsNothing);
    expect(find.text('아크릴'), findsNothing);
    await tapFilter('가방');
    expect(find.text('에코백'), findsNothing);
    expect(find.text('포토카드'), findsOneWidget);
    expect(find.text('아크릴'), findsOneWidget);
    expect(find.byIcon(Icons.remove_circle_outline), findsOneWidget);
    await tapFilter('가방');
    expect(find.text('3/3'), findsOneWidget);

    await tapFilter('가방');
    await tapFilter('카드');
    expect(find.text('2/3'), findsOneWidget);
    await tapFilter('가방');
    expect(find.text('1/3'), findsOneWidget);
    expect(find.text('포토카드'), findsOneWidget);
    await tapFilter('카드');
    expect(find.text('아크릴'), findsOneWidget);
    expect(find.text('포토카드'), findsNothing);
    await tester.enterText(find.byType(TextField), '에코백');
    await tester.pumpAndSettle();
    expect(find.text('0/3'), findsOneWidget);
    await tapFilter('전체');
    expect(find.text('1/3'), findsOneWidget);
    expect(find.byKey(const Key('catalog-add-list-button')), findsOneWidget);
  });

  testWidgets(
      'shared barcode finds individual designs without the hidden lineup',
      (tester) async {
    final appState = _VariantCatalogState();
    final palette = paletteSpecFor(AppPalette.zeroTwoPink);
    await tester.pumpWidget(ChangeNotifierProvider<AppState>.value(
      value: appState,
      child: MaterialApp(
        locale: const Locale('ko'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: [
          DeokivePalette(
            primary: palette.primary,
            accent: palette.accent,
            background: palette.background,
            text: palette.text,
            softSurface: Colors.white,
          )
        ]),
        home: const CatalogDatabaseScreen(),
      ),
    ));
    await tester.enterText(find.byType(TextField), '1234567890123');
    await tester.pumpAndSettle();
    expect(find.text('아크릴 전체 구성'), findsNothing);
    expect(find.text('아크릴 디자인 01'), findsOneWidget);
    expect(find.text('아크릴 디자인 02'), findsOneWidget);
  });

  testWidgets(
      'catalog searches all languages but displays one localized product',
      (tester) async {
    final appState = _SmallCatalogState();
    final palette = paletteSpecFor(AppPalette.zeroTwoPink);
    await tester.pumpWidget(ChangeNotifierProvider<AppState>.value(
      value: appState,
      child: MaterialApp(
        locale:
            const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: [
          DeokivePalette(
            primary: palette.primary,
            accent: palette.accent,
            background: palette.background,
            text: palette.text,
            softSurface: Colors.white,
          )
        ]),
        home: const CatalogDatabaseScreen(),
      ),
    ));
    await tester.enterText(find.byType(TextField), 'Photocard');
    await tester.pumpAndSettle();
    expect(find.text('小卡'), findsOneWidget);
    expect(find.text('포토카드'), findsNothing);
    await tester.enterText(find.byType(TextField), 'フォトカード');
    await tester.pumpAndSettle();
    expect(find.text('小卡'), findsOneWidget);
    expect(find.byKey(const Key('catalog-add-list-button')), findsOneWidget);
    await tester.enterText(find.byType(TextField), '포토카드');
    await tester.pumpAndSettle();
    expect(find.text('小卡'), findsOneWidget);
  });

  test(
      'catalog names share one product and non-main photos are not auto-attached',
      () {
    const entry = GoodsCatalogEntry(
      nameKo: '포토카드',
      nameEn: 'Photocard',
      nameJa: 'フォトカード',
      nameZh: '小卡',
      nameZhHant: '小卡',
      nameAliases: ['旧商品名'],
      category: '카드',
      characterName: '하치와레',
      imageUrl: 'https://example.com/item.jpg',
      imageRole: 'reference',
    );
    expect(entry.displayName(locale: 'en'), 'Photocard');
    expect(entry.displayName(locale: 'ja'), 'フォトカード');
    expect(entry.displayName(locale: 'zh-Hant'), '小卡');
    expect(entry.searchNames, contains('旧商品名'));
    expect(catalogEntryImageReference(entry), isNull);
  });

  testWidgets(
      'catalog multi-select keeps choices across searches and saves to one folder',
      (tester) async {
    const target = FolderItem(
      id: 'target',
      name: 'Target',
      icon: Icons.folder_rounded,
      color: Colors.blue,
    );
    final appState = _SmallCatalogState()
      ..folders.addAll([
        const FolderItem(
          id: 'other',
          name: 'Other',
          icon: Icons.folder_rounded,
          color: Colors.blue,
        ),
        target,
      ]);
    final palette = paletteSpecFor(AppPalette.zeroTwoPink);
    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: MaterialApp(
          locale: const Locale('ko'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: palette.primary),
            extensions: [
              DeokivePalette(
                primary: palette.primary,
                accent: palette.accent,
                background: palette.background,
                text: palette.text,
                softSurface: Colors.white,
              )
            ],
          ),
          home: const CatalogDatabaseScreen(initialFolder: target),
        ),
      ),
    );

    await tester.tap(find.byKey(const Key('catalog-multi-select')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '포토카드');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('catalog-entry-checkbox')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '아크릴');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('catalog-entry-checkbox')));
    await tester.pumpAndSettle();
    expect(find.text('2개 선택됨'), findsOneWidget);

    final addSelected = find.byKey(const Key('catalog-add-selected'));
    final addDestination =
        find.byKey(const Key('catalog-import-destination-add-button'));
    await tester.tap(addSelected);
    await tester.pumpAndSettle();
    expect(find.text('굿즈 2개 추가 위치'), findsOneWidget);
    // Closing the destination sheet leaves the selections available to retry.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('2개 선택됨'), findsOneWidget);
    expect(appState.goodsItems, isEmpty);
    await tester.tap(addSelected);
    await tester.pumpAndSettle();
    final beforeSave = DateUtils.dateOnly(DateTime.now());
    await tester.tap(addDestination);
    await tester.pumpAndSettle();

    expect(appState.goodsItems, hasLength(2));
    expect(
        appState.goodsItems.map((item) => item.folderId).toSet(), {'target'});
    expect(appState.goodsItems.map((item) => item.id).toSet(), hasLength(2));
    expect(
        appState.goodsItems.map((item) => item.name).toSet(), {'포토카드', '아크릴'});
    final purchaseDates =
        appState.goodsItems.map((item) => item.purchaseDate).toSet();
    expect(purchaseDates, hasLength(1));
    expect(purchaseDates.single,
        isIn([beforeSave, DateUtils.dateOnly(DateTime.now())]));
    expect(find.text('여러 개 선택'), findsOneWidget);
    await expectAddNoticeToExpire(tester);
  });

  testWidgets(
      'catalog database add flow keeps a live context after sheet close',
      (tester) async {
    final appState = AppState()
      ..isLoggedIn = true
      ..folders.add(
        const FolderItem(
          id: 'default-folder',
          name: 'Default',
          icon: Icons.folder_rounded,
          color: Colors.blue,
        ),
      );
    final entry = kFullCatalog.firstWhere(
      (item) =>
          (item.imageUrl ?? '').isEmpty && (item.localImagePath ?? '').isEmpty,
    );
    final palette = paletteSpecFor(AppPalette.zeroTwoPink);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: MaterialApp(
          locale: const Locale('ko'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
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
          home: const CatalogDatabaseScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), entry.nameKo);
    await tester.pumpAndSettle();
    await tester.tap(find.text(entry.nameKo).last);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('catalog-add-sheet-button')));
    await tester.pumpAndSettle();
    expect(find.text('Default'), findsOneWidget);

    final beforeSave = DateUtils.dateOnly(DateTime.now());
    await tester.tap(
      find.byKey(const Key('catalog-import-destination-add-button')),
    );
    await tester.pumpAndSettle();

    expect(appState.goodsItems, hasLength(1));
    expect(appState.goodsItems.single.name, entry.nameKo);
    expect(appState.goodsItems.single.folderId, 'default-folder');
    expect(appState.goodsItems.single.purchaseDate,
        isIn([beforeSave, DateUtils.dateOnly(DateTime.now())]));
    await expectAddNoticeToExpire(tester);
  });

  testWidgets('catalog database can add to local guest storage',
      (tester) async {
    final appState = AppState()
      ..isLoggedIn = false
      ..folders.add(
        const FolderItem(
          id: 'default-folder',
          name: 'Default',
          icon: Icons.folder_rounded,
          color: Colors.blue,
        ),
      );
    final entry = kFullCatalog.firstWhere(
      (item) =>
          (item.imageUrl ?? '').isEmpty && (item.localImagePath ?? '').isEmpty,
    );
    final palette = paletteSpecFor(AppPalette.zeroTwoPink);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: MaterialApp(
          locale: const Locale('ko'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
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
          home: const CatalogDatabaseScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), entry.nameKo);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('catalog-add-list-button')).first);
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const Key('catalog-import-destination-add-button')),
    );
    await tester.pumpAndSettle();

    expect(appState.goodsItems, hasLength(1));
    expect(appState.goodsItems.single.name, entry.nameKo);
    expect(appState.goodsItems.single.folderId, 'default-folder');
  });

  testWidgets('catalog database preserves image reference when adding an item',
      (tester) async {
    final appState = AppState()
      ..isLoggedIn = false
      ..folders.add(
        const FolderItem(
          id: 'default-folder',
          name: 'Default',
          icon: Icons.folder_rounded,
          color: Colors.blue,
        ),
      );
    final entry = kFullCatalog.firstWhere(
      (item) =>
          (item.localImagePath ?? '').isNotEmpty &&
          item.nameKo.trim().isNotEmpty,
    );
    final palette = paletteSpecFor(AppPalette.zeroTwoPink);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: MaterialApp(
          locale: const Locale('ko'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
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
          home: const CatalogDatabaseScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), entry.nameKo);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('catalog-add-list-button')).first);
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const Key('catalog-import-destination-add-button')),
    );
    await tester.pumpAndSettle();

    final savedItem = appState.goodsItems.single;
    expect(savedItem.name, entry.nameKo);
    expect(savedItem.folderId, 'default-folder');
    expect(savedItem.imageUrl, isNotNull);
    expect(savedItem.imageUrl, isNotEmpty);
    expect(savedItem.imageUrl, entry.localImagePath);
    expect(savedItem.imageBytesList, isEmpty);
  });

  testWidgets('catalog database add list button keeps visible foreground',
      (tester) async {
    final appState = AppState()
      ..isLoggedIn = false
      ..folders.add(
        const FolderItem(
          id: 'default-folder',
          name: 'Default',
          icon: Icons.folder_rounded,
          color: Colors.blue,
        ),
      );
    final entry = kFullCatalog.firstWhere(
      (item) => item.nameKo.trim().isNotEmpty,
    );
    final palette = paletteSpecFor(AppPalette.zeroTwoPink);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: MaterialApp(
          locale: const Locale('ko'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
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
          home: const CatalogDatabaseScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), entry.nameKo);
    await tester.pumpAndSettle();

    final buttonFinder = find.byKey(const Key('catalog-add-list-button')).first;
    final addTextFinder = find.descendant(
      of: buttonFinder,
      matching: find.text('추가하기'),
    );
    final addIconFinder = find.descendant(
      of: buttonFinder,
      matching: find.byIcon(Icons.add_rounded),
    );
    final addTextStyle = tester.widget<Text>(addTextFinder).style!;
    final addIconTheme = IconTheme.of(tester.element(addIconFinder));
    final expectedForeground =
        Theme.of(tester.element(buttonFinder)).colorScheme.primary;

    expect(addTextStyle.color, expectedForeground);
    expect(addTextStyle.shadows, isEmpty);
    expect(addIconTheme.color, expectedForeground);
    expect(tester.getSize(addTextFinder).width, greaterThan(0));
    expect(tester.getSize(addTextFinder).width, greaterThanOrEqualTo(46));
    expect(tester.getSize(buttonFinder).width, greaterThanOrEqualTo(84));
  });

  testWidgets('catalog destination add button keeps visible foreground',
      (tester) async {
    final appState = AppState()
      ..isLoggedIn = false
      ..folders.add(
        const FolderItem(
          id: 'default-folder',
          name: 'Default',
          icon: Icons.folder_rounded,
          color: Colors.blue,
        ),
      );
    final entry = kFullCatalog.firstWhere(
      (item) => item.nameKo.trim().isNotEmpty,
    );
    final palette = paletteSpecFor(AppPalette.zeroTwoPink);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: MaterialApp(
          locale: const Locale('ko'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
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
          home: const CatalogDatabaseScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), entry.nameKo);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('catalog-add-list-button')).first);
    await tester.pumpAndSettle();

    final buttonFinder = find.byKey(
      const Key('catalog-import-destination-add-button'),
    );
    final addTextFinder = find.descendant(
      of: buttonFinder,
      matching: find.text('선택한 폴더에 추가'),
    );
    final addIconFinder = find.descendant(
      of: buttonFinder,
      matching: find.byIcon(Icons.add_rounded),
    );
    final addTextStyle = tester.widget<Text>(addTextFinder).style!;
    final addIconTheme = IconTheme.of(tester.element(addIconFinder));
    final expectedForeground =
        Theme.of(tester.element(buttonFinder)).colorScheme.primary;

    expect(addTextStyle.color, expectedForeground);
    expect(addTextStyle.shadows, isEmpty);
    expect(addIconTheme.color, expectedForeground);
    expect(tester.getSize(addTextFinder).width, greaterThanOrEqualTo(116));
  });

  testWidgets('catalog add sheet button keeps visible foreground',
      (tester) async {
    final appState = AppState()
      ..isLoggedIn = false
      ..folders.add(
        const FolderItem(
          id: 'default-folder',
          name: 'Default',
          icon: Icons.folder_rounded,
          color: Colors.blue,
        ),
      );
    final entry = kFullCatalog.firstWhere(
      (item) => item.nameKo.trim().isNotEmpty,
    );
    final palette = paletteSpecFor(AppPalette.zeroTwoPink);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: MaterialApp(
          locale: const Locale('ko'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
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
          home: const CatalogDatabaseScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), entry.nameKo);
    await tester.pumpAndSettle();
    await tester.tap(find.text(entry.nameKo).last);
    await tester.pumpAndSettle();

    final buttonFinder = find.byKey(const Key('catalog-add-sheet-button'));
    final addTextFinder = find.descendant(
      of: buttonFinder,
      matching: find.text('내 굿즈에 추가'),
    );
    final addIconFinder = find.descendant(
      of: buttonFinder,
      matching: find.byIcon(Icons.add_rounded),
    );
    final addTextStyle = tester.widget<Text>(addTextFinder).style!;
    final addIconTheme = IconTheme.of(tester.element(addIconFinder));
    final expectedForeground =
        Theme.of(tester.element(buttonFinder)).colorScheme.primary;

    expect(addTextStyle.color, expectedForeground);
    expect(addTextStyle.fontFamilyFallback, contains('Malgun Gothic'));
    expect(addIconTheme.color, expectedForeground);
    expect(tester.getSize(addTextFinder).width, greaterThanOrEqualTo(78));
  });

  testWidgets('catalog database can add even when saved folders are empty',
      (tester) async {
    final appState = AppState()..isLoggedIn = false;
    final entry = kFullCatalog.firstWhere(
      (item) =>
          (item.imageUrl ?? '').isEmpty && (item.localImagePath ?? '').isEmpty,
    );
    final palette = paletteSpecFor(AppPalette.zeroTwoPink);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: MaterialApp(
          locale: const Locale('ko'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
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
          home: const CatalogDatabaseScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), entry.nameKo);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('catalog-add-list-button')).first);
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const Key('catalog-import-destination-add-button')),
    );
    await tester.pumpAndSettle();

    expect(appState.folders.map((folder) => folder.name), contains('기본 폴더'));
    expect(appState.goodsItems, hasLength(1));
    expect(appState.goodsItems.single.folderId, 'default-folder');
  });
}

class _FilterCatalogState extends _SmallCatalogState {
  @override
  List<GoodsCatalogEntry> get curatedCatalogEntries => [
        ...super.curatedCatalogEntries,
        const GoodsCatalogEntry(
            nameKo: '에코백', category: '가방', characterName: '치이카와'),
      ];
}

class _SmallCatalogState extends AppState {
  @override
  List<GoodsCatalogEntry> get curatedCatalogEntries => const [
        GoodsCatalogEntry(
            nameKo: '포토카드',
            nameEn: 'Photocard',
            nameJa: 'フォトカード',
            nameZh: '小卡',
            nameZhHant: '小卡',
            category: '카드',
            characterName: '하치와레'),
        GoodsCatalogEntry(
            nameKo: '아크릴', category: '아크릴 스탠드', characterName: '하치와레'),
      ];
}

class _VariantCatalogState extends AppState {
  @override
  List<GoodsCatalogEntry> get curatedCatalogEntries => const [
        GoodsCatalogEntry(
          nameKo: '아크릴 전체 구성',
          category: '아크릴',
          characterName: '미확인',
          catalogRole: 'collection_parent',
          variantGroupKey: 'lineup',
          variantIndex: 0,
          variantCount: 2,
          barcode: '1234567890123',
        ),
        GoodsCatalogEntry(
          nameKo: '아크릴 디자인 01',
          category: '아크릴',
          characterName: '미확인',
          catalogRole: 'variant',
          variantGroupKey: 'lineup',
          variantIndex: 1,
          variantCount: 2,
          collectionBarcode: '1234567890123',
        ),
        GoodsCatalogEntry(
          nameKo: '아크릴 디자인 02',
          category: '아크릴',
          characterName: '미확인',
          catalogRole: 'variant',
          variantGroupKey: 'lineup',
          variantIndex: 2,
          variantCount: 2,
          collectionBarcode: '1234567890123',
        ),
      ];
}
