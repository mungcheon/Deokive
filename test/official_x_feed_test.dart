import 'dart:convert';

import 'package:deokive/data/information_feed.dart';
import 'package:deokive/l10n/app_language.dart';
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
      'accountNames': {
        'Pokemon_cojp': {'ko': '포켓몬 공식', 'ja': 'ポケモン公式'}
      },
      'posts': {
        'Pokemon_cojp': [
          '2128715932176388466',
          '2128715932176388466',
          '2126179210368557371',
          'bad',
        ],
        'unlisted': ['2128715932176388467'],
      },
      'titles': {'2128715932176388466': '新商品の発売日が決定！'},
      'photos': {
        '2128715932176388466': 'https://pbs.twimg.com/media/item.jpg',
        '2126179210368557371':
            'https://pbs.twimg.com/profile_images/avatar.jpg',
      },
    }));
    expect(feed.accounts.keys, ['Pokemon_cojp']);
    expect(feed.accounts['Pokemon_cojp']!.nameFor('ko'), '포켓몬 공식');
    expect(feed.accounts['Pokemon_cojp']!.nameFor('en'), '@Pokemon_cojp');
    expect(feed.posts, hasLength(2));
    final post = feed.posts.first;
    expect(post.id, 'info_public_x_2128715932176388466');
    expect(post.author, '@Pokemon_cojp');
    expect(post.sourceUrl,
        'https://x.com/Pokemon_cojp/status/2128715932176388466');
    expect(informationGenreFor(post), InformationGenre.pokemon);
    expect(post.title, '新商品の発売日が決定！');
    expect(post.imageUrl, 'https://pbs.twimg.com/media/item.jpg');
    expect(feed.posts.last.imageUrl, isNull);
  });

  testWidgets('the X list shows one photo and detail uses the localized source',
      (tester) async {
    final feed = parseOfficialXFeed('''
      {"version":1,"accounts":{"Pokemon_cojp":"pokemon"},
      "accountNames":{"Pokemon_cojp":{"ko":"포켓몬 공식","ja":"ポケモン公式"}},
      "posts":{"Pokemon_cojp":["2128715932176388466","2126179210368557371"]},
      "titles":{"2128715932176388466":"新商品の発売日が決定！","2126179210368557371":"店舗の営業時間変更"},
      "photos":{"2128715932176388466":"https://pbs.twimg.com/media/item.jpg"}}
    ''');
    final app = AppState()
      ..officialXAccounts = feed.accounts
      ..appLanguage = AppLanguage.japanese;
    app.boardPosts.addAll(feed.posts);
    await tester.pumpWidget(ChangeNotifierProvider.value(
      value: app,
      child: MaterialApp(
        locale: const Locale('ja'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const InformationScreen(),
      ),
    ));
    await tester.pumpAndSettle();
    final photos = find.byWidgetPredicate(
        (widget) => widget is Image && widget.image is NetworkImage);
    expect(find.byTooltip('公式Xアカウント'), findsOneWidget);
    expect(find.text('店舗の営業時間変更'), findsOneWidget);
    expect(photos, findsOneWidget);
    await tester.tap(find.text('新商品の発売日が決定！'));
    await tester.pumpAndSettle();
    expect(find.text('新商品の発売日が決定！'), findsOneWidget);
    expect(find.text('出典：ポケモン公式'), findsOneWidget);
    expect(photos, findsOneWidget);
    expect(find.text('Xで原文を見る'), findsNothing);
    expect(find.text('Xの原文と写真を読み込む'), findsNothing);
  });
}
