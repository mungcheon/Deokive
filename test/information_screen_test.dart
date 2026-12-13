import 'dart:convert';
import 'dart:io';

import 'package:deokive/data/board_posts.dart';
import 'package:deokive/data/information_feed.dart';
import 'package:deokive/l10n/generated/app_localizations.dart';
import 'package:deokive/screens/board_screen.dart';
import 'package:deokive/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  test('published feed contains valid, categorized posts with HTTPS sources',
      () {
    final source = File('assets/info_posts.json').readAsStringSync();
    final rawPosts = (jsonDecode(source) as Map)['posts'] as List;
    final posts = parsePublishedInformation(source);
    expect(posts, hasLength(rawPosts.length));
    expect(posts, isNotEmpty);
    expect(posts.every((post) => informationGenreFor(post) != null), isTrue);
    expect(posts.every((post) => Uri.parse(post.sourceUrl!).scheme == 'https'),
        isTrue);
  });

  testWidgets(
      'information has two sections and only opens approved information',
      (tester) async {
    final state = AppState();

    BoardPost post(String id, String title, BoardPostTag tag,
        {bool approved = true}) {
      return BoardPost(
        id: id,
        tag: tag,
        title: title,
        summary: 'News summary',
        content: 'Article body',
        date: DateTime(2026, 12, 11),
        approved: approved,
      );
    }

    state.boardPosts.addAll([
      post('bot_chiikawa_market_1', 'Chiikawa news', BoardPostTag.info),
      post('bot_pokemon_center_2', 'Pokémon news', BoardPostTag.info),
      post('bot_goodsmile_pending', 'Pending article', BoardPostTag.info,
          approved: false),
      post('general_1', 'Old discussion', BoardPostTag.general),
      post('private_1', 'Ordinary info tag', BoardPostTag.info),
    ]);

    await tester.pumpWidget(ChangeNotifierProvider.value(
      value: state,
      child: const MaterialApp(
        locale: Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: InformationScreen(),
      ),
    ));

    expect(find.text('Information feed'), findsOneWidget);
    expect(find.text('Saved information'), findsOneWidget);
    expect(find.text('Old discussion'), findsNothing);
    expect(find.text('Pending article'), findsNothing);
    expect(find.text('Ordinary info tag'), findsNothing);

    await tester.tap(find.text('Chiikawa'));
    await tester.pumpAndSettle();
    expect(find.text('Chiikawa news'), findsOneWidget);
    expect(find.text('Pokémon news'), findsNothing);

    await tester.tap(find.byTooltip('Like'));
    await tester.pumpAndSettle();
    expect(state.isPostLiked('bot_chiikawa_market_1'), isTrue);
    expect(find.byTooltip('Remove like'), findsOneWidget);
    expect(state.informationPosts.first.viewCount, 0);

    await tester.tap(find.byTooltip('Save post'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved information'));
    await tester.pumpAndSettle();
    expect(find.text('Chiikawa news'), findsOneWidget);
    expect(find.text('Pokémon news'), findsNothing);

    await tester.tap(find.text('Chiikawa news'));
    await tester.pumpAndSettle();
    expect(find.text('Article body'), findsOneWidget);
    expect(state.informationPosts.first.viewCount, 1);
    expect(
        find.byWidgetPredicate((widget) =>
            widget is Semantics && widget.properties.label == 'Views 1'),
        findsOneWidget);
    expect(find.byType(TextField), findsNothing);

    await tester.tap(find.byTooltip('Unsave post'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('No saved posts yet.'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    state.dispose();
  });
}
