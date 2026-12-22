import 'package:deokive/data/catalog/all.dart';
import 'package:deokive/models/folder_item.dart';
import 'package:deokive/models/goods_catalog_entry.dart';
import 'package:deokive/screens/catalog_database_screen.dart';
import 'package:deokive/state/app_state.dart';
import 'package:deokive/theme/deokive_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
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
    await tester.tap(addDestination);
    await tester.pumpAndSettle();

    expect(appState.goodsItems, hasLength(2));
    expect(
        appState.goodsItems.map((item) => item.folderId).toSet(), {'target'});
    expect(appState.goodsItems.map((item) => item.id).toSet(), hasLength(2));
    expect(
        appState.goodsItems.map((item) => item.name).toSet(), {'포토카드', '아크릴'});
    expect(find.text('여러 개 선택'), findsOneWidget);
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

    await tester.tap(
      find.byKey(const Key('catalog-import-destination-add-button')),
    );
    await tester.pumpAndSettle();

    expect(appState.goodsItems, hasLength(1));
    expect(appState.goodsItems.single.name, entry.nameKo);
    expect(appState.goodsItems.single.folderId, 'default-folder');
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

class _SmallCatalogState extends AppState {
  @override
  List<GoodsCatalogEntry> get curatedCatalogEntries => const [
        GoodsCatalogEntry(
            nameKo: '포토카드', category: '카드', characterName: '하치와레'),
        GoodsCatalogEntry(
            nameKo: '아크릴', category: '아크릴 스탠드', characterName: '하치와레'),
      ];
}
