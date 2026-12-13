import 'dart:convert';

import 'package:deokive/l10n/generated/app_localizations.dart';
import 'package:deokive/screens/cloud_archive_screen.dart';
import 'package:deokive/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as cloud;

void main() {
  testWidgets('disabled Google sign-in shows an availability message',
      (tester) async {
    final client = (await tester.runAsync(() async {
      return cloud.SupabaseClient(
        'https://test.supabase.co',
        'test-key',
        authOptions: const cloud.AuthClientOptions(autoRefreshToken: false),
      );
    }))!;
    final settingsRequests = <String>[];
    final authSettings = MockClient((request) async {
      settingsRequests.add(request.url.path);
      return http.Response(
        '{"external":{"google":false,"kakao":true}}',
        200,
      );
    });

    await tester.pumpWidget(_testApp(
      home:
          CloudArchiveScreen(client: client, authSettingsClient: authSettings),
    ));
    await tester.tap(find.text('Google로 계속하기'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(settingsRequests, ['/auth/v1/settings']);

    expect(find.text('지금은 지원이 안됩니다'), findsOneWidget);
    await tester.tap(find.text('확인'));
    await tester.pumpAndSettle();
    expect(
        tester
            .widget<FilledButton>(find.widgetWithText(
              FilledButton,
              '카카오로 계속하기',
            ))
            .onPressed,
        isNotNull);

    await tester.pumpWidget(const SizedBox());
    authSettings.close();
    await tester.runAsync(client.dispose);
  });

  testWidgets(
      'first social sign-in requires a Deokive nickname and uses the default avatar',
      (tester) async {
    const providerName = '카카오에서 온 이름';
    const nickname = '덕이브닉네임';
    Map<String, dynamic>? savedMetadata;
    final client = await _signInTestClient(
      tester,
      metadata: {'full_name': providerName},
      handleRequest: (request, user) {
        if (request.url.path.endsWith('/account_profiles')) {
          return http.Response('[{"tag":"deokive1"}]', 200, request: request);
        }
        expect(request.url.path, '/auth/v1/user');
        expect(request.method, 'PUT');
        final payload = jsonDecode(request.body) as Map<String, dynamic>;
        savedMetadata = payload['data'] as Map<String, dynamic>;
        return http.Response(
          jsonEncode({
            ...user,
            'user_metadata': {'full_name': providerName, ...?savedMetadata},
          }),
          200,
          request: request,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      },
    );
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => AppState(),
      child: _testApp(
        home: CloudArchiveProfileGate(
          client: client,
          child: const Scaffold(body: Text('기기 보관함')),
        ),
      ),
    ));

    expect(find.text('덕이브 프로필 만들기'), findsOneWidget);
    expect(find.byIcon(Icons.person_outline), findsOneWidget);
    expect(find.text(providerName), findsNothing);
    expect(find.text('기기 보관함'), findsNothing);
    await tester.tap(find.text('프로필 저장'));
    await tester.pumpAndSettle();
    expect(savedMetadata, isNull);

    await tester.enterText(find.byType(TextFormField), nickname);
    await tester.tap(find.text('프로필 저장'));
    await tester.pumpAndSettle();
    expect(savedMetadata, {'deokive_nickname': nickname});
    expect(find.text('기기 보관함'), findsOneWidget);

    await tester
        .pumpWidget(_testApp(home: CloudArchiveScreen(client: client)));
    await tester.pumpAndSettle();
    expect(find.text(nickname), findsOneWidget);
    expect(find.text('@deokive1'), findsOneWidget);
    expect(find.byIcon(Icons.person_outline), findsOneWidget);
    expect(find.byType(TextFormField), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(client.dispose);
  });

  testWidgets('a server quota rejection shows the free archive limit',
      (tester) async {
    final client = await _signInTestClient(
      tester,
      metadata: {'deokive_nickname': '클라우드계정'},
      handleRequest: (request, _) {
        final path = request.url.path;
        if (path.endsWith('/account_profiles')) {
          return http.Response('[{"tag":"deokive1"}]', 200, request: request);
        }
        if (path.endsWith('/account_archives')) {
          return http.Response('[]', 200,
              request: request, headers: {'content-type': 'application/json'});
        }
        expect(path, endsWith('/rpc/save_account_archive'));
        return http.Response(
          '{"code":"PT413","message":"Account archive quota exceeded"}',
          413,
          request: request,
          headers: {'content-type': 'application/json'},
        );
      },
    );
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => AppState(),
      child: _testApp(home: CloudArchiveScreen(client: client)),
    ));
    await tester.pumpAndSettle();
    Future<void> waitFor(Finder finder) async {
      for (var frame = 0; frame < 40 && finder.evaluate().isEmpty; frame++) {
        await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 10)));
        await tester.pump(const Duration(milliseconds: 50));
      }
      await tester.pump(const Duration(milliseconds: 300));
      expect(finder, findsOneWidget,
          reason: tester
              .widgetList<Text>(find.byType(Text))
              .map((text) => text.data)
              .join(" | "));
    }

    await tester.tap(find.text('이 기기의 데이터를 클라우드에 저장'));
    await waitFor(find.text('계속'));
    await tester.tap(find.text('계속'));
    await waitFor(find.text('무료 저장 한도를 모두 사용했어요'));
    expect(find.text('무료 저장 한도를 모두 사용했어요'), findsOneWidget);
    expect(find.textContaining('이전 클라우드 백업은 그대로예요'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(client.dispose);
  });
}

Widget _testApp({required Widget home}) => MaterialApp(
      locale: const Locale('ko'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    );

Future<cloud.SupabaseClient> _signInTestClient(
  WidgetTester tester, {
  required Map<String, dynamic> metadata,
  required http.Response Function(http.Request, Map<String, dynamic>)
      handleRequest,
}) async {
  const userId = '00000000-0000-0000-0000-000000000001';
  String segment(Map<String, dynamic> value) =>
      base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  final claims = segment({
    'sub': userId,
    'exp': DateTime.now().add(const Duration(days: 1)).millisecondsSinceEpoch ~/
        1000,
  });
  final token = '${segment({'alg': 'HS256'})}.$claims.c2ln';
  final user = {
    'id': userId,
    'aud': 'authenticated',
    'created_at': '2026-12-13T00:00:00Z',
    'app_metadata': {'provider': 'kakao'},
    'user_metadata': metadata,
  };
  return (await tester.runAsync(() async {
    final client = cloud.SupabaseClient(
      'https://test.supabase.co',
      'test-key',
      authOptions: const cloud.AuthClientOptions(autoRefreshToken: false),
      httpClient: MockClient((request) async {
        if (request.url.path.endsWith('/token')) {
          return http.Response(
            jsonEncode({
              'access_token': token,
              'refresh_token': 'refresh',
              'token_type': 'bearer',
              'user': user,
            }),
            200,
            headers: {'content-type': 'application/json; charset=utf-8'},
          );
        }
        return handleRequest(request, user);
      }),
    );
    await client.auth.signInWithPassword(
      email: 'test@example.com',
      password: 'test-password',
    );
    return client;
  }))!;
}
