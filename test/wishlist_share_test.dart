import 'dart:convert';

import 'package:deokive/l10n/generated/app_localizations.dart';
import 'package:deokive/models/goods_item.dart';
import 'package:deokive/screens/wishlist_share_screen.dart';
import 'package:deokive/services/wishlist_share.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:qr_flutter/qr_flutter.dart';

const id = '11111111-2222-4333-8444-555555555555';
const asset = 'assets/catalog_images/12345678901234567890.webp';

http.Response response([Object? body]) =>
    http.Response.bytes(utf8.encode(jsonEncode(body)), 200);
Map<String, dynamic> info({int seconds = 3600}) {
  final start = DateTime.utc(2026, 1, 1);
  return {
    'id': id,
    'expires': start.add(Duration(seconds: seconds)).toIso8601String(),
    'now': start.toIso8601String()
  };
}

Widget app(Widget child) => MaterialApp(
      locale: const Locale('ko'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    );

void main() {
  test(
      'a public URL only contains the read token and strips previous parameters',
      () async {
    final api = WishlistApi(rpc: (_, __) async => response(info()));
    final link = (await api.manage('device-secret'))!;
    final url =
        link.url(Uri.parse('https://example.com/app/?code=private#token'));
    expect(url.toString(), 'https://example.com/app/?wishlist=1#wish=$id');
    expect(WishlistLink.parse(url), id);
    expect(WishlistLink.parse(Uri.parse('https://example.com/#wish=invalid')),
        isNull);
    expect(link.remaining.inMinutes, inInclusiveRange(59, 60));
  });

  test(
      'photos are opt-in thumbnails and arbitrary network references are ignored',
      () {
    final original = img.encodePng(img.Image(width: 400, height: 200));
    expect(WishPreview('품목', 'https://private.example/secret').toJson(),
        {'name': '품목'});
    final preview = WishPreview('품목', asset, original);
    final restored = WishPreview.fromJson(preview.toJson());
    expect(restored.asset, isNull);
    expect(img.decodeJpg(restored.photo!)!.width, 240);
    expect(img.decodeJpg(restored.photo!)!.height, 120);
  });

  testWidgets('publish selection with 24 hour default and revoke via owner key',
      (tester) async {
    final calls = <Map<String, dynamic>>[];
    final api = WishlistApi(rpc: (fn, payload) async {
      calls.add(payload);
      return response(payload['p_action'] == 'publish' ? info() : null);
    });
    await tester.pumpWidget(app(WishlistShareScreen(
      enabled: true,
      api: api,
      ownerKey: () async => 'secret',
      nameFor: (item) => item.name,
      items: [
        GoodsItem.fromJson({
          'id': 'a',
          'name': '상품 A',
          'memo': '비밀',
          'paidPrice': 123,
          'storageLocation': '집',
          'imageUrl': asset
        }),
        GoodsItem.fromJson({'id': 'b', 'name': '상품 B'}),
      ],
    )));
    await tester.pumpAndSettle();
    await tester.tap(find.text('상품 B'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('공유 링크 만들기'));
    await tester.pumpAndSettle();
    expect(calls.last['p_hours'], 24);
    expect(calls.last['p_entries'], [
      {'name': '상품 A', 'asset': asset}
    ]);
    expect(find.byType(QrImageView), findsOneWidget);
    await tester.ensureVisible(find.text('공유 중단'));
    await tester.tap(find.text('공유 중단'));
    await tester.pumpAndSettle();
    expect(calls.last, {'p_action': 'stop', 'p_owner': 'secret'});
    expect(find.byType(QrImageView), findsNothing);
  });

  testWidgets('viewer removes items at server expiry even without reload',
      (tester) async {
    final api = WishlistApi(
        rpc: (_, __) async => response({
              ...info(seconds: 3),
              'entries': [
                {'name': '상품 A'}
              ]
            }));
    await tester.pumpWidget(app(WishlistViewer(id: id, api: api)));
    await tester.pumpAndSettle();
    expect(find.text('상품 A'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    expect(find.text('상품 A'), findsNothing);
    expect(find.textContaining('공유가 종료'), findsOneWidget);
  });

  testWidgets('viewer stops showing a revoked link on status check',
      (tester) async {
    final api = WishlistApi(
        rpc: (_, payload) async => response(payload['p_status'] == true
            ? null
            : {
                ...info(),
                'entries': [
                  {'name': '상품 B'}
                ]
              }));
    await tester.pumpWidget(app(WishlistViewer(id: id, api: api)));
    await tester.pumpAndSettle();
    expect(find.text('상품 B'), findsOneWidget);
    await tester.pump(const Duration(seconds: 21));
    await tester.pumpAndSettle();
    expect(find.text('상품 B'), findsNothing);
    expect(find.textContaining('공유가 종료'), findsOneWidget);
  });
}
