import 'dart:convert';

import 'package:deokive/data/information_feed.dart';
import 'package:deokive/l10n/generated/app_localizations.dart';
import 'package:deokive/screens/board_screen.dart';
import 'package:deokive/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  test('official X posts use a stable ID, account attribution and trusted URL',
      () {
    final feed = parseOfficialXFeed(jsonEncode({
      'version': 1,
      'accounts': {'Pokemon_cojp': 'pokemon', 'invalid/path': 'chiikawa'},
      'posts': {
        'Pokemon_cojp': ['2128715932176388466', '2128715932176388466', 'bad'],
        'unlisted': ['2128715932176388467'],
      },
    }));
    expect(feed.accounts, ['Pokemon_cojp']);
    final post = feed.posts.single;
    expect(post.id, 'info_public_x_2128715932176388466');
    expect(post.author, '@Pokemon_cojp');
    expect(post.sourceUrl,
        'https://x.com/Pokemon_cojp/status/2128715932176388466');
    expect(informationGenreFor(post), InformationGenre.pokemon);
    expect(post.content, isEmpty);
  });

  testWidgets('X references appear in information and open the original detail',
      (tester) async {
    final feed = parseOfficialXFeed('''
      {"version":1,"accounts":{"Pokemon_cojp":"pokemon"},
      "posts":{"Pokemon_cojp":["2128715932176388466"]}}
    ''');
    final app = AppState()..officialXAccounts = feed.accounts;
    app.boardPosts.addAll(feed.posts);
    await tester.pumpWidget(ChangeNotifierProvider.value(
      value: app,
      child: MaterialApp(
        locale: const Locale('ko'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const InformationScreen(),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.byTooltip('공식 X 계정'), findsOneWidget);
    await tester.tap(find.text('@Pokemon_cojp'));
    await tester.pumpAndSettle();
    expect(find.text('X에서 원문 보기'), findsOneWidget);
    expect(find.text('X 원문과 사진 불러오기'), findsOneWidget);
    expect(app.officialXContentAllowed, isFalse);
  });
}
