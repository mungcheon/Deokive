import 'package:deokive/l10n/generated/app_localizations.dart';
import 'package:deokive/models/folder_item.dart';
import 'package:deokive/models/goods_catalog_entry.dart';
import 'package:deokive/models/goods_item.dart';
import 'package:deokive/screens/add_goods_screen.dart';
import 'package:deokive/screens/folders_screen.dart';
import 'package:deokive/screens/home_screen.dart';
import 'package:deokive/screens/settings_screen.dart';
import 'package:deokive/state/app_state.dart';
import 'package:deokive/theme/deokive_palette.dart';
import 'package:deokive/utils/catalog_goods_importer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

const _entry = GoodsCatalogEntry(
  nameKo: '아크릴 굿즈',
  nameEn: 'Acrylic goods',
  nameJa: 'アクリルグッズ',
  nameZh: '亚克力周边',
  nameZhHant: '壓克力周邊',
  category: '아크릴',
  characterName: '',
  nameAliases: ['예전 굿즈 이름'],
  sourceUrl: 'https://example.com/official-item',
);

const _defaultFolder = FolderItem(
  id: 'default-folder',
  name: '기본 폴더',
  icon: Icons.folder,
  color: Colors.blue,
);

class _CatalogState extends AppState {
  @override
  List<GoodsCatalogEntry> get curatedCatalogEntries => const [_entry];
}

void main() {
  testWidgets('home localizes the badge and old DB entries on language change',
      (tester) async {
    final app = _CatalogState()..folders.add(_defaultFolder);
    final imported = goodsItemFromCatalogEntry(
        appState: app, entry: _entry, folder: _defaultFolder);
    final legacy = GoodsItem.fromJson({
      ...imported.toJson(),
      'id': 'old',
      'name': '예전 굿즈 이름',
    }..remove('catalogNames'));
    app.goodsItems.addAll([imported, legacy]);
    app.assignShowcaseSlot(0, legacy.id);
    app.equipBadgeInSlot(0, 'count_01');

    await tester.pumpWidget(_app(app, const Locale('en'), const HomeScreen()));
    expect(find.text('Acrylic goods'), findsOneWidget);
    expect(find.text('New Collector'), findsOneWidget);

    await tester.pumpWidget(_app(app, const Locale('ja'), const HomeScreen()));
    await tester.pumpAndSettle();
    expect(find.text('アクリルグッズ'), findsOneWidget);
    expect(find.text('駆け出しコレクター'), findsOneWidget);
    expect(find.text('갓 태어난 덕후'), findsNothing);

    final restored = GoodsItem.fromJson(imported.toJson());
    expect(app.localizedGoodsName(restored, 'zh_Hant'), '壓克力周邊');
    expect(
        app.localizedGoodsName(restored.copyWith(name: '내 이름'), 'en'), '내 이름');
  });

  testWidgets('settings and system folders are localized and custom names stay',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(580, 1150));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final app = AppState()
      ..folders.addAll([
        _defaultFolder,
        _defaultFolder.copyWith(
            id: kSystemWishlistFolderId, name: '위시리스트', isSystemWishlist: true),
        _defaultFolder.copyWith(id: 'custom', name: '소중한 굿즈'),
      ]);

    const locale = Locale('en');
    final l = lookupAppLocalizations(locale);
    await tester.pumpWidget(_app(app, locale, const SettingsScreen()));
    expect(find.text(l.settingsPalette), findsOneWidget);
    expect(find.text(l.settingsTextSize), findsOneWidget);
    expect(find.text(l.paletteZeroTwo), findsOneWidget);

    await tester.pumpWidget(_app(app, locale, const FoldersScreen()));
    await tester.pumpAndSettle();
    expect(find.text(l.collectionTitle), findsOneWidget);
    expect(find.text(l.wishlistFolderName), findsOneWidget);
    expect(find.text(l.defaultFolderName), findsOneWidget);
    expect(find.text('소중한 굿즈'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('settings opens mail with only the support recipient filled in',
      (tester) async {
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final messenger = tester.binding.defaultBinaryMessenger;
    final launches = <MethodCall>[];
    var canOpenMail = true;
    messenger.setMockMethodCallHandler(channel, (call) async {
      launches.add(call);
      return canOpenMail;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    const locale = Locale('en');
    final l = lookupAppLocalizations(locale);
    await tester.pumpWidget(_app(AppState(), locale, const SettingsScreen()));
    final support = find.text(l.support);
    await tester.scrollUntilVisible(support, 240);
    await tester.tap(support);
    await tester.pumpAndSettle();

    expect(launches.single.method, 'launch');
    expect(launches.single.arguments['url'], 'mailto:deokivecs@gmail.com');
    expect(find.byType(SettingsScreen), findsOneWidget);

    canOpenMail = false;
    await tester.tap(support);
    await tester.pumpAndSettle();
    expect(find.text(l.mailLaunchFailed), findsOneWidget);
  });

  testWidgets(
      'goods entered through the catalog picker retain translated names',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(580, 1150));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final app = _CatalogState();
    GoodsItem? saved;
    const locale = Locale('en');
    final l = lookupAppLocalizations(locale);
    await tester.pumpWidget(_app(
      app,
      locale,
      Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () async {
              saved = await Navigator.of(context).push<GoodsItem>(
                MaterialPageRoute(
                  builder: (_) => const AddGoodsScreen(folder: _defaultFolder),
                ),
              );
            },
            child: const Text('Open form'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('Open form'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(l.catalogPickerTitle));
    await tester.pumpAndSettle();
    final search = find.descendant(
      of: find.byType(Dialog),
      matching: find.byType(TextField),
    );
    await tester.enterText(search, 'Acrylic');
    await tester.pumpAndSettle();
    expect(find.text('Acrylic goods'), findsWidgets);
    expect(find.text(l.catalogPickerCount(1)), findsOneWidget);
    await tester.tap(find.text(l.collectionSelect));
    await tester.pumpAndSettle();
    tester
        .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger).first)
        .clearSnackBars();
    await tester.pumpAndSettle();

    final save = find.text('저장');
    await tester.scrollUntilVisible(save, 280,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(save);
    await tester.pumpAndSettle();

    expect(saved?.name, 'Acrylic goods');
    expect(app.localizedGoodsName(saved!, 'ja'), 'アクリルグッズ');
  });
}

Widget _app(AppState app, Locale locale, Widget home) =>
    ChangeNotifierProvider.value(
      value: app,
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: const [
          DeokivePalette(
            primary: Colors.pink,
            accent: Colors.purple,
            background: Colors.white,
            softSurface: Colors.white,
            text: Colors.black,
          ),
        ]),
        home: home,
      ),
    );
