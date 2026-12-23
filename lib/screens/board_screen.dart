import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/board_posts.dart';
import '../data/information_feed.dart';
import '../l10n/app_language.dart';
import '../l10n/app_strings.dart';
import '../l10n/generated/app_localizations.dart';
import '../services/official_x_translation.dart';
import '../state/app_state.dart';
import '../theme/deokive_palette.dart';
import '../widgets/deokive_header_title.dart';
import '../widgets/deokive_section_tabs.dart';
import '../widgets/official_x_embed.dart';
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
  const InformationScreen(
      {super.key, this.initialCategory = BoardPostTag.info});

  final BoardPostTag initialCategory;

  @override
  State<InformationScreen> createState() => _InformationScreenState();
}

class _InformationScreenState extends State<InformationScreen> {
  final _search = TextEditingController();
  late BoardPostTag _category = widget.initialCategory;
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

  void _openXAccounts(List<String> accounts) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListView(
          children: [
            ListTile(
                title: Text(AppLocalizations.of(context).officialXAccounts)),
            for (final handle in accounts)
              ListTile(
                title: Text('@$handle'),
                trailing: const Icon(Icons.open_in_new_rounded),
                onTap: () => launchUrl(Uri.https('x.com', '/$handle'),
                    mode: LaunchMode.externalApplication),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppStrings.translations(context);
    final app = context.watch<AppState>();
    final theme = Theme.of(context);
    final primary =
        theme.extension<DeokivePalette>()?.primary ?? theme.colorScheme.primary;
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
      appBar: deokiveAppBar(screenTitle: l.informationTab),
      floatingActionButton: app.canPublishNotice &&
              !_savedOnly &&
              _category == BoardPostTag.notice
          ? FloatingActionButton(
              elevation: 0,
              tooltip: l.informationWriteNotice,
              backgroundColor: primary.withValues(alpha: .78),
              foregroundColor: theme.colorScheme.onPrimary,
              shape: const CircleBorder(),
              onPressed: () =>
                  Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) => const BoardPostEditorScreen(),
              )),
              child: const Icon(Icons.edit_outlined),
            )
          : null,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: DeokiveSectionTabs<bool>(
                selected: _savedOnly,
                onSelected: (saved) => setState(() => _savedOnly = saved),
                tabs: [
                  (
                    value: false,
                    label: l.informationBoard,
                    icon: Icons.forum_outlined
                  ),
                  (
                    value: true,
                    label: l.informationArchive,
                    icon: Icons.bookmark_outline_rounded
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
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
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 10, 4),
              child: Row(
                children: [
                  Expanded(
                      child: Wrap(
                    spacing: 6,
                    children: [
                      for (final tag in [
                        BoardPostTag.notice,
                        BoardPostTag.info
                      ])
                        ChoiceChip(
                          label: Text(tag == BoardPostTag.notice
                              ? l.informationNoticeCategory
                              : l.informationTab),
                          showCheckmark: false,
                          selected: _category == tag,
                          selectedColor: primary.withValues(alpha: .20),
                          visualDensity: VisualDensity.compact,
                          onSelected: (_) => setState(() {
                            _category = tag;
                            _search.clear();
                          }),
                        ),
                    ],
                  )),
                  if (_category == BoardPostTag.info &&
                      !_savedOnly &&
                      app.officialXAccounts.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.alternate_email_rounded),
                      tooltip: l.officialXAccounts,
                      onPressed: () => _openXAccounts(app.officialXAccounts),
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
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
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
                    final summary = post.xPostId == null
                        ? translation?.summary ?? post.summary
                        : l.officialXPost;
                    final tags = _tagsFor(post, l);
                    return Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side:
                            BorderSide(color: theme.colorScheme.outlineVariant),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _openPost(post),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (_PostPhoto.hasImage(post)) ...[
                                SizedBox.square(
                                  dimension: 60,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child:
                                        _PostPhoto(post: post, preview: true),
                                  ),
                                ),
                                const SizedBox(width: 10),
                              ],
                              Expanded(
                                  child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: post.tag.color
                                              .withValues(alpha: .16),
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                            post.tag == BoardPostTag.notice
                                                ? l.informationNoticeCategory
                                                : l.informationTab,
                                            style: TextStyle(
                                                color: post.tag.color,
                                                fontSize: 11,
                                                fontWeight: FontWeight.w900)),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                          child: Text(
                                              translation?.title ?? post.title,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                  fontSize: 14.5,
                                                  fontWeight:
                                                      FontWeight.w800))),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  _PostDate(post),
                                  if (summary.isNotEmpty)
                                    Text(summary,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis),
                                  if (tags.isNotEmpty)
                                    _PostTags(tags: tags, onTag: _selectTag),
                                ],
                              )),
                              _Bookmark(post: post),
                            ],
                          ),
                        ),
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
    final height = preview ? 60.0 : 420.0;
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
            if (current.xPostId != null)
              _OfficialXContent(post: current)
            else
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
                  label: Text(current.xPostId == null
                      ? l.informationSource
                      : l.officialXOpenOriginal),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _OfficialXContent extends StatefulWidget {
  const _OfficialXContent({required this.post});

  final BoardPost post;

  @override
  State<_OfficialXContent> createState() => _OfficialXContentState();
}

class _OfficialXContentState extends State<_OfficialXContent> {
  Future<String?>? _translation;
  String? _translationKey;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final app = context.watch<AppState>();
    if (!app.officialXContentAllowed) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.officialXPrivacy),
          TextButton(
            onPressed: () => launchUrl(
                Uri.parse(
                    'https://help.x.com/en/x-for-websites-ads-info-and-privacy'),
                mode: LaunchMode.externalApplication),
            child: Text(l.officialXPrivacyLink),
          ),
          FilledButton(
            onPressed: app.allowOfficialXContent,
            child: Text(l.officialXLoad),
          ),
        ],
      );
    }
    final language = app.appLanguage.translationCode;
    final id = widget.post.xPostId!;
    final key = '$id:$language';
    if (_translationKey != key) {
      _translationKey = key;
      _translation = translateOfficialXPost(widget.post, language);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FutureBuilder<String?>(
          key: ValueKey(key),
          future: _translation,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done)
              return const LinearProgressIndicator();
            if (snapshot.hasError)
              return Text(l.officialXTranslationUnavailable);
            if (!snapshot.hasData) return const SizedBox.shrink();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.officialXTranslation,
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 6),
                SelectableText(snapshot.data!),
                const SizedBox(height: 12),
              ],
            );
          },
        ),
        officialXEmbed(id, language, l.officialXPost),
      ],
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
