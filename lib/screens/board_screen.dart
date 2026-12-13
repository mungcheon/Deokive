import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/board_posts.dart';
import '../data/information_feed.dart';
import '../l10n/app_strings.dart';
import '../l10n/app_language.dart';
import '../l10n/generated/app_localizations.dart';
import '../state/app_state.dart';

enum _Section { feed, saved }

String _genreName(AppLocalizations l, InformationGenre genre) =>
    switch (genre) {
      InformationGenre.chiikawa => l.informationChiikawa,
      InformationGenre.pokemon => l.informationPokemon,
      InformationGenre.figures => l.informationFigures,
      InformationGenre.lottery => l.informationLottery,
      InformationGenre.other => l.informationOther,
    };

class InformationScreen extends StatefulWidget {
  const InformationScreen({super.key});

  @override
  State<InformationScreen> createState() => _InformationScreenState();
}

class _InformationScreenState extends State<InformationScreen> {
  _Section _section = _Section.feed;
  InformationGenre? _genre;

  void _openPost(BoardPost post) {
    context.read<AppState>().incrementBoardPostView(post.id);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => _InformationDetail(post: post),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final state = context.watch<AppState>();
    final isSaved = _section == _Section.saved;
    final posts = state.informationPosts
        .where((post) => !isSaved || state.isPostBookmarked(post.id))
        .toList()
      ..sort((a, b) {
        final byDate = b.date.compareTo(a.date);
        return byDate == 0 ? a.id.compareTo(b.id) : byDate;
      });
    final genres =
        posts.map(informationGenreFor).whereType<InformationGenre>().toSet();
    final selectedGenre = !isSaved && genres.contains(_genre) ? _genre : null;
    final visiblePosts = selectedGenre == null
        ? posts
        : posts
            .where((post) => informationGenreFor(post) == selectedGenre)
            .toList();

    return Scaffold(
      appBar: AppBar(title: Text(l.informationTab)),
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: SegmentedButton<_Section>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                      value: _Section.feed, label: Text(l.informationBoard)),
                  ButtonSegment(
                      value: _Section.saved, label: Text(l.informationArchive)),
                ],
                selected: {_section},
                onSelectionChanged: (value) =>
                    setState(() => _section = value.single),
              ),
            ),
            if (!isSaved && genres.length > 1)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    for (final genre in [
                      null,
                      ...InformationGenre.values.where(genres.contains)
                    ])
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: ChoiceChip(
                          label: Text(genre == null
                              ? l.informationAllGenres
                              : _genreName(l, genre)),
                          selected: selectedGenre == genre,
                          onSelected: (selected) =>
                              setState(() => _genre = selected ? genre : null),
                        ),
                      ),
                  ],
                ),
              ),
            Expanded(
              child: visiblePosts.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(isSaved
                            ? l.informationArchiveEmpty
                            : l.informationEmpty),
                      ),
                    )
                  : ListView.separated(
                      key: PageStorageKey(
                          'information-${_section.name}-${selectedGenre?.name}'),
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
                      itemCount: visiblePosts.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final post = visiblePosts[index];
                        final translation = state.cachedTranslationFor(
                          post.id,
                          state.appLanguage.translationCode,
                        );
                        final summary = translation?.summary ?? post.summary;
                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ListTile(
                                onTap: () => _openPost(post),
                                title: Text(translation?.title ?? post.title),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _PostMetadata(post),
                                    if (summary.isNotEmpty)
                                      Text(summary,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis),
                                  ],
                                ),
                                trailing: const Icon(Icons.chevron_right),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: _InformationActions(post: post),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PostMetadata extends StatelessWidget {
  const _PostMetadata(this.post);

  final BoardPost post;

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final genre = informationGenreFor(post);
    final date =
        MaterialLocalizations.of(context).formatMediumDate(post.date.toLocal());
    return Text(
      genre == null ? date : '${_genreName(l, genre)} · $date',
      style: Theme.of(context).textTheme.labelMedium,
    );
  }
}

class _InformationDetail extends StatelessWidget {
  const _InformationDetail({required this.post});

  final BoardPost post;

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final app = context.watch<AppState>();
    final current = app.informationPosts
            .where((entry) => entry.id == post.id)
            .firstOrNull ??
        post;
    final translation =
        app.cachedTranslationFor(current.id, app.appLanguage.translationCode);
    final source = Uri.tryParse(current.sourceUrl ?? '');
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.informationBoard)),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _PostMetadata(current),
            const SizedBox(height: 8),
            Text(translation?.title ?? current.title,
                style: theme.textTheme.headlineSmall),
            const SizedBox(height: 8),
            _InformationActions(post: current),
            const Divider(height: 24),
            SelectableText(translation?.content ?? current.content),
            if (source != null &&
                source.scheme == 'https' &&
                source.host.isNotEmpty &&
                source.userInfo.isEmpty) ...[
              const SizedBox(height: 16),
              SelectableText('${l.informationSource} · $source'),
            ],
          ],
        ),
      ),
    );
  }
}

class _InformationActions extends StatelessWidget {
  const _InformationActions({required this.post});

  final BoardPost post;

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final app = context.watch<AppState>();
    final liked = app.isPostLiked(post.id);
    final saved = app.isPostBookmarked(post.id);
    final number = MaterialLocalizations.of(context).formatDecimal;
    return Row(
      children: [
        IconButton(
          tooltip: liked ? l.informationUnlike : l.informationLike,
          isSelected: liked,
          icon: const Icon(Icons.favorite_border_rounded, size: 20),
          selectedIcon: const Icon(Icons.favorite_rounded, size: 20),
          onPressed: () => app.togglePostLike(post.id),
        ),
        Text(number(app.likeCountFor(post.id))),
        const SizedBox(width: 16),
        Semantics(
          container: true,
          label: '${l.informationViews} ${number(post.viewCount)}',
          excludeSemantics: true,
          child: Tooltip(
            message: l.informationViews,
            child: Row(
              children: [
                const Icon(Icons.visibility_outlined, size: 18),
                const SizedBox(width: 5),
                Text(number(post.viewCount)),
              ],
            ),
          ),
        ),
        const Spacer(),
        IconButton(
          tooltip: saved ? l.informationUnsave : l.informationSave,
          isSelected: saved,
          icon: const Icon(Icons.bookmark_border_rounded, size: 21),
          selectedIcon: const Icon(Icons.bookmark_rounded, size: 21),
          onPressed: () => app.togglePostBookmark(post.id),
        ),
      ],
    );
  }
}
