import 'dart:convert';

import 'package:deokive/data/raid_map_places.dart';
import 'package:deokive/screens/raid_map_screen.dart';
import 'package:deokive/screens/raid_screen.dart';
import 'package:deokive/screens/calendar_screen.dart';
import 'package:deokive/l10n/generated/app_localizations.dart';
import 'package:deokive/state/app_state.dart';
import 'package:deokive/theme/deokive_palette.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestTileProvider extends TileProvider {
  static final _image = MemoryImage(base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR4nGNgYGBgAAAABQABpfZFQAAAAABJRU5ErkJggg==',
  ));

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) =>
      _image;
}

void main() {
  testWidgets('the raid tab keeps calendar and map in one screen',
      (tester) async {
    final appState = AppState();
    await tester.pumpWidget(ChangeNotifierProvider.value(
      value: appState,
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: const [
          DeokivePalette(
            primary: Colors.pink,
            accent: Colors.purple,
            background: Colors.white,
            text: Colors.black,
            softSurface: Colors.white,
          ),
        ]),
        home: RaidScreen(tileProvider: _TestTileProvider()),
      ),
    ));
    expect(find.text('Raids'), findsOneWidget);
    expect(find.byType(CalendarScreen), findsOneWidget);
    expect(find.byType(RaidMapScreen), findsNothing);
    await tester.tap(find.text('Map'));
    await tester.pumpAndSettle();
    expect(find.byType(RaidMapScreen), findsOneWidget);
    expect(find.text('South Korea'), findsOneWidget);
    await tester.tap(find.text('Calendar'));
    await tester.pumpAndSettle();
    expect(find.byType(CalendarScreen), findsOneWidget);
    expect(find.byType(RaidMapScreen), findsNothing);
    await tester.pumpWidget(const SizedBox());
    appState.dispose();
  });

  test('an event expires at midnight in the venue country', () {
    final event = raidMapPlaces
        .singleWhere((place) => place.category == RaidMapCategory.popup);
    expect(event.isListedAt(DateTime.utc(2026, 12, 22, 14, 59)), isTrue);
    expect(event.isListedAt(DateTime.utc(2026, 12, 22, 15)), isFalse);
  });

  testWidgets('country and category filters update the map and list',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 650));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: RaidMapScreen(tileProvider: _TestTileProvider()),
    ));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ListTile, '애니메이트 홍대'), findsOneWidget);
    expect(tester.widget<MarkerLayer>(find.byType(MarkerLayer)).markers,
        hasLength(2));

    await tester.tap(find.text('China'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ListTile, '애니메이트 홍대'), findsNothing);
    final venue = find.widgetWithText(ListTile, '百联ZX创趣场');
    expect(venue, findsOneWidget);
    await tester.tap(venue);
    await tester.pumpAndSettle();
    expect(find.text('Official info'), findsOneWidget);
    expect(find.text('上海市黄浦区南京东路340–372号'), findsWidgets);

    Navigator.of(tester.element(find.byType(RaidMapScreen))).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pop-ups'));
    await tester.pumpAndSettle();
    expect(find.text('No places match these filters.'), findsOneWidget);
    expect(
        tester.widget<MarkerLayer>(find.byType(MarkerLayer)).markers, isEmpty);
  });
}
