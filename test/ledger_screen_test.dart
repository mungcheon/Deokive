import 'dart:io';

import 'package:deokive/l10n/generated/app_localizations.dart';
import 'package:deokive/models/goods_item.dart';
import 'package:deokive/models/ledger_expense.dart';
import 'package:deokive/screens/home_screen.dart';
import 'package:deokive/screens/ledger_screen.dart';
import 'package:deokive/screens/root_screen.dart';
import 'package:deokive/state/app_state.dart';
import 'package:deokive/theme/deokive_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

void main() {
  test('ledger money keeps exact decimal amounts by currency', () {
    expect(LedgerExpense.parseAmount('12.50', 'USD'), 1250);
    expect(LedgerExpense.parseAmount('1,000', 'KRW'), 1000);
    expect(LedgerExpense.parseAmount('12.50', 'JPY'), isNull);
    expect(LedgerExpense.parseAmount('1,00', 'USD'), isNull);
    expect(LedgerExpense.parseAmount('0', 'KRW'), isNull);
  });

  test('expenses survive a device reload and restoring an older backup',
      () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final directory =
        await Directory.systemTemp.createTemp('deokive-ledger-test-');
    Hive.init(directory.path);
    final previous = AppState();
    final reopened = AppState();
    try {
      expect(await previous.startWithAutoNickname(), isTrue);
      final expense = LedgerExpense(
        id: 'stored-expense',
        title: 'Shipping',
        date: DateTime(2026, 12, 13),
        amountMinor: 1250,
        currencyCode: 'USD',
      );
      await previous.saveLedgerExpense(expense);

      expect(await reopened.startWithAutoNickname(), isTrue);
      expect(reopened.ledgerExpenses.single.toJson(), expense.toJson());
      final oldArchive = reopened.exportCloudArchive()
        ..remove('ledgerExpenses');
      await reopened.restoreCloudArchive(oldArchive);
      expect(reopened.ledgerExpenses.single.toJson(), expense.toJson());
      await reopened.deleteLedgerExpense(expense.id);
      expect(reopened.ledgerExpenses, isEmpty);
    } finally {
      previous.dispose();
      reopened.dispose();
      await Hive.close();
      await for (final entity in directory.list()) {
        if (entity is File) await entity.delete();
      }
      await directory.delete();
    }
  });

  testWidgets('the center home button and the ledger work at mobile width',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final state = AppState();
    final today = DateTime.now().toIso8601String();
    state.goodsItems.addAll([
      GoodsItem.fromJson({
        'id': 'fixture',
        'name': 'Collectible fixture',
        'quantity': 2,
        'paidPrice': 4000,
        'purchaseDate': today,
      }),
      GoodsItem.fromJson({
        'id': 'wish',
        'name': 'Wishlist fixture',
        'paidPrice': 9000,
        'purchaseDate': today,
        'purchaseState': 'wished',
      }),
      GoodsItem.fromJson({
        'id': 'undated',
        'name': 'Undated fixture',
        'paidPrice': 1000,
      }),
    ]);
    const palette = DeokivePalette(
      primary: Colors.pink,
      accent: Colors.purple,
      background: Colors.white,
      text: Colors.black,
      softSurface: Colors.white,
    );
    await tester.pumpWidget(ChangeNotifierProvider.value(
      value: state,
      child: MaterialApp(
        locale: const Locale('ko'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: const [palette]),
        home: const RootScreen(),
      ),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(tester.getCenter(find.byTooltip('홈')).dx, closeTo(160, 0.5));
    await tester.tap(find.text('가계부'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(LedgerScreen), findsOneWidget);
    expect(find.text('Collectible fixture'), findsOneWidget);
    expect(find.text('Wishlist fixture'), findsNothing);
    expect(find.text('Undated fixture'), findsOneWidget);
    expect(find.text('KRW 8,000'), findsNWidgets(2));

    await tester.tap(find.byTooltip('지출 추가'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.enterText(find.widgetWithText(TextFormField, '지출 항목'), '배송비');
    await tester.enterText(find.widgetWithText(TextFormField, '금액'), '2000');
    await tester.tap(find.text('저장'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('배송비'), findsOneWidget);
    expect(find.text('KRW 10,000'), findsOneWidget);
    final backup = state.exportCloudArchive();
    expect(
        LedgerExpense.readList(backup['ledgerExpenses']).single.title, '배송비');

    await tester.tap(find.byTooltip('홈'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    state.dispose();
  });
}
