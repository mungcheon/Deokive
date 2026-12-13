import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/board_posts.dart';
import '../data/information_feed.dart';
import '../l10n/app_language.dart';
import '../l10n/app_strings.dart';
import '../l10n/generated/app_localizations.dart';
import '../state/app_state.dart';
import '../widgets/deokive_header_title.dart';
import 'board_post_editor_screen.dart';

String? _topicName(AppLocalizations l, InformationGenre? genre) =>
    switch (genre) {
      InformationGenre.chiikawa => l.informationChiikawa,
      InformationGenre.pokemon => l.informationPokemon,
      InformationGenre.figures => l.informationFigures,
      InformationGenre.lottery => l.informationLottery,
      _ => null,
    };

List<String> _tagsFor(BoardPost post, AppLocalizations l) =>
    post.tag != BoardPostTag.info
        ? const []
        : readBoardHashtags([
            ...post.hashtags,
            if (_topicName(l, informationGenreFor(post)) case final name?) name,
            for (final match
                in RegExp(r'(?:^|\s)#([^\s#.,;!?/]+)').allMatches(post.content))
              match.group(1)!,
          ]);

String _tagKey(String value) =>
    value.toLowerCase().replaceAll(RegExp(r'[#_\s-]'), '');

class InformationScreen extends StatefulWidget {
  const InformationScreen({super.key});

  @override
  State<InformationScreen> createState() => _InformationScreenState();
}

class _InformationScreenState extends State<InformationScreen> {
  final _search = TextEditingController();
  BoardPostTag _category = BoardPostTag.info;
  bool _savedOnly = false;
  bool _newestFirst = true;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _selectTag(String tag) {
    setState(() {
      _category = BoardPostTag.info;
      _search.text = '#$tag';
      _search.selection = TextSelection.collapsed(offset: _search.text.length);
    });
  }

  bool _matches(BoardPost post, AppLocalizations l, AppState app) {
    final query = _search.text.trim().toLowerCase();
    if (query.isEmpty) return true;
    final tags = _tagsFor(post, l);
    final genre = informationGenreFor(post);
    final keys = {
      for (final tag in tags) _tagKey(tag),
      if (genre != null && genre != InformationGenre.other) _tagKey(genre.name),
    };
    if (query.startsWith('#')) {
      final requested = _tagKey(query);
      return requested.isEmpty || keys.any((tag) => tag.contains(requested));
    }
    final translated =
        app.cachedTranslationFor(post.id, app.appLanguage.translationCode);
    final searchable = [
      post.title,
      post.summary,
      post.content,
      translated?.title ?? '',
      translated?.summary ?? '',
      ...tags,
      ...keys,
    ].join(' ').toLowerCase();
    return query.split(RegExp(r'\s+')).every(searchable.contains);
  }

  void _openPost(BoardPost post) {
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => _InformationDetail(
        post: post,
        onTag: (tag) {
          _selectTag(tag);
          Navigator.of(context).pop();
        },
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final app = context.watch<AppState>();
    final posts = app.informationPosts
        .where((post) => post.tag == _category)
        .where((post) => !_savedOnly || app.isPostBookmarked(post.id))
        .where((post) => _matches(post, l, app))
        .toList()
      ..sort((a, b) {
        final dateOrder =
            _newestFirst ? b.date.compareTo(a.date) : a.date.compareTo(b.date);
        return dateOrder == 0 ? a.id.compareTo(b.id) : dateOrder;
      });
    return Scaffold(
      appBar: deokiveAppBar(actions: [
        IconButton(
          tooltip: l.informationArchive,
          isSelected: _savedOnly,
          icon: const Icon(Icons.bookmark_border_rounded),
          selectedIcon: const Icon(Icons.bookmark_rounded),
          onPressed: () => setState(() => _savedOnly = !_savedOnly),
        ),
        if (app.canPublishNotice && _category == BoardPostTag.notice)
          IconButton(
            tooltip: l.informationWriteNotice,
            icon: const Icon(Icons.edit_note_rounded),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(
              builder: (_) => const BoardPostEditorScreen(),
            )),
          ),
      ]),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<BoardPostTag>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(
                        value: BoardPostTag.notice,
                        label: Text(l.informationNoticeCategory)),
                    ButtonSegment(
                        value: BoardPostTag.info,
                        label: Text(l.informationTab)),
                  ],
                  selected: {_category},
                  onSelectionChanged: (selected) => setState(() {
                    _category = selected.single;
                    _search.clear();
                  }),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 6, 6),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _search,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        isDense: true,
                        prefixIcon: const Icon(Icons.search_rounded),
                        hintText: l.informationSearchHint,
                        suffixIcon: _search.text.isEmpty
                            ? null
                            : IconButton(
                                tooltip: MaterialLocalizations.of(context)
                                    .deleteButtonTooltip,
                                icon: const Icon(Icons.clear_rounded),
                                onPressed: () => setState(_search.clear),
                              ),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  PopupMenuButton<bool>(
                    tooltip: l.informationSort,
                    icon: const Icon(Icons.sort_rounded),
                    initialValue: _newestFirst,
                    onSelected: (value) => setState(() => _newestFirst = value),
                    itemBuilder: (_) => [
                      PopupMenuItem(
                          value: true, child: Text(l.informationNewest)),
                      PopupMenuItem(
                          value: false, child: Text(l.informationOldest)),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: app.refreshInformation,
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
                  itemCount: posts.isEmpty ? 1 : posts.length,
                  itemBuilder: (context, index) {
                    if (posts.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(28),
                        child: Text(
                            _savedOnly
                                ? l.informationArchiveEmpty
                                : l.informationEmpty,
                            textAlign: TextAlign.center),
                      );
                    }
                    final post = posts[index];
                    final translation = app.cachedTranslationFor(
                        post.id, app.appLanguage.translationCode);
                    final summary = translation?.summary ?? post.summary;
                    final tags = _tagsFor(post, l);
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
                                _PostDate(post),
                                if (summary.isNotEmpty)
                                  Text(summary,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis),
                              ],
                            ),
                            trailing: _Bookmark(post: post),
                          ),
                          if (_PostPhoto.hasImage(post))
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: InkWell(
                                    onTap: () => _openPost(post),
                                    child:
                                        _PostPhoto(post: post, preview: true)),
                              ),
                            ),
                          if (tags.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                              child: _PostTags(tags: tags, onTag: _selectTag),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PostDate extends StatelessWidget {
  const _PostDate(this.post);

  final BoardPost post;

  @override
  Widget build(BuildContext context) => Text(
        MaterialLocalizations.of(context).formatMediumDate(post.date.toLocal()),
        style: Theme.of(context).textTheme.labelMedium,
      );
}

class _PostTags extends StatelessWidget {
  const _PostTags({required this.tags, required this.onTag});

  final List<String> tags;
  final ValueChanged<String> onTag;

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 6,
        runSpacing: 4,
        children: [
          for (final tag in tags)
            ActionChip(
              visualDensity: VisualDensity.compact,
              label: Text('#$tag'),
              onPressed: () => onTag(tag),
            ),
        ],
      );
}

class _PostPhoto extends StatelessWidget {
  const _PostPhoto({required this.post, this.preview = false});

  final BoardPost post;
  final bool preview;

  static bool hasImage(BoardPost post) =>
      post.imageBytes?.isNotEmpty == true ||
      publicInformationImage(post.imageUrl) != null;

  @override
  Widget build(BuildContext context) {
    final uri = publicInformationImage(post.imageUrl);
    final height = preview ? 150.0 : 420.0;
    final fit = preview ? BoxFit.cover : BoxFit.contain;
    Widget unavailable(BuildContext context, Object error, StackTrace? stack) =>
        const SizedBox.shrink();
    final Widget photo;
    if (post.imageBytes case final bytes? when bytes.isNotEmpty) {
      photo = Image.memory(bytes,
          width: double.infinity, fit: fit, errorBuilder: unavailable);
    } else if (uri != null) {
      photo = uri.hasScheme
          ? Image.network(uri.toString(),
              width: double.infinity,
              fit: fit,
              errorBuilder: unavailable,
              webHtmlElementStrategy: WebHtmlElementStrategy.fallback)
          : Image.asset(uri.path,
              width: double.infinity, fit: fit, errorBuilder: unavailable);
    } else {
      return const SizedBox.shrink();
    }
    return ConstrainedBox(
        constraints: BoxConstraints(maxHeight: height), child: photo);
  }
}

class _InformationDetail extends StatelessWidget {
  const _InformationDetail({required this.post, required this.onTag});

  final BoardPost post;
  final ValueChanged<String> onTag;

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
    final tags = _tagsFor(current, l);
    return Scaffold(
      appBar: deokiveAppBar(
        screenTitle: current.tag == BoardPostTag.notice
            ? l.informationNoticeCategory
            : l.informationTab,
        actions: [
          _Bookmark(post: current),
          if (app.canPublishNotice &&
              current.tag == BoardPostTag.notice &&
              current.id.startsWith('srv_'))
            IconButton(
              tooltip: l.informationEditNotice,
              icon: const Icon(Icons.edit_outlined),
              onPressed: () =>
                  Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) => BoardPostEditorScreen(existing: current),
              )),
            ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _PostDate(current),
            const SizedBox(height: 8),
            Text(translation?.title ?? current.title,
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 14),
            if (_PostPhoto.hasImage(current)) ...[
              ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: _PostPhoto(post: current)),
              const SizedBox(height: 16),
            ],
            SelectableText(translation?.content ?? current.content),
            if (tags.isNotEmpty) ...[
              const SizedBox(height: 16),
              _PostTags(tags: tags, onTag: onTag),
            ],
            if (source != null &&
                source.scheme == 'https' &&
                source.host.isNotEmpty &&
                source.userInfo.isEmpty)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: () =>
                      launchUrl(source, mode: LaunchMode.externalApplication),
                  icon: const Icon(Icons.open_in_new_rounded, size: 16),
                  label: Text(l.informationSource),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Bookmark extends StatelessWidget {
  const _Bookmark({required this.post});

  final BoardPost post;

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final app = context.watch<AppState>();
    final saved = app.isPostBookmarked(post.id);
    return IconButton(
      tooltip: saved ? l.informationUnsave : l.informationSave,
      isSelected: saved,
      icon: const Icon(Icons.bookmark_border_rounded, size: 21),
      selectedIcon: const Icon(Icons.bookmark_rounded, size: 21),
      onPressed: () => app.togglePostBookmark(post.id),
    );
  }
}
