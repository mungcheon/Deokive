import 'dart:convert';

import 'board_posts.dart';

enum InformationGenre {
  chiikawa,
  pokemon,
  figures,
  lottery,
  other;

  static InformationGenre? fromName(String? name) {
    for (final genre in values) {
      if (genre.name == name) return genre;
    }
    return null;
  }
}

InformationGenre? informationGenreFor(BoardPost post) {
  if (post.tag != BoardPostTag.info || !post.approved) return null;
  final publishedGenre = InformationGenre.fromName(post.informationGenre);
  if (publishedGenre != null) return publishedGenre;

  final bot = infoBotByLabel(post.author);
  if (bot == null && !post.id.startsWith('bot_')) return null;
  final id = bot?.id ?? post.id;
  if (id.contains('kuji')) return InformationGenre.lottery;
  if (id.contains('chiikawa') || id.contains('nagano')) {
    return InformationGenre.chiikawa;
  }
  if (id.contains('pokemon')) return InformationGenre.pokemon;
  if (id.contains('goodsmile') || id.contains('bandai')) {
    return InformationGenre.figures;
  }
  return InformationGenre.other;
}

const _publicInformationPrefix = 'info_public_';
const officialXPostPrefix = 'info_public_x_';

final _xHandle = RegExp(r'^[A-Za-z0-9_]{1,15}$');
final _xPostId = RegExp(r'^[1-9][0-9]{15,19}$');
final _xPhotoPath = RegExp(r'^/media/[A-Za-z0-9_-]+(?:\.[A-Za-z0-9]+)?$');

bool isXPostId(String value) => _xPostId.hasMatch(value);

class OfficialXAccount {
  const OfficialXAccount(this.handle, this.names);

  final String handle;
  final Map<String, String> names;

  String nameFor(String language) => names[language] ?? '@$handle';
}

({Map<String, OfficialXAccount> accounts, List<BoardPost> posts})
    parseOfficialXFeed(String raw) {
  final data = jsonDecode(raw);
  if (data is! Map ||
      data['version'] != 1 ||
      data['accounts'] is! Map ||
      data['posts'] is! Map) {
    throw const FormatException('Invalid official X feed');
  }
  final accounts = <String, OfficialXAccount>{};
  final posts = <String, BoardPost>{};
  final titles = data['titles'];
  final titleTranslations = data['titleTranslations'];
  final photos = data['photos'];
  final accountNames = data['accountNames'];
  final maximumDate = DateTime.now().toUtc().add(const Duration(days: 1));
  for (final MapEntry(:key, :value) in (data['accounts'] as Map).entries) {
    if (key is! String || !_xHandle.hasMatch(key) || value is! String) continue;
    final genre = InformationGenre.fromName(value);
    if (genre == null) continue;
    final names = accountNames is Map ? accountNames[key] : null;
    accounts[key] = OfficialXAccount(
      key,
      Map.unmodifiable({
        if (names is Map)
          for (final language in ['ko', 'en', 'ja', 'zh_Hans', 'zh_Hant'])
            if (names[language] case final String name
                when name.trim().isNotEmpty)
              language: name.trim(),
      }),
    );
    final ids = data['posts'][key];
    if (ids is! List) continue;
    for (final id in ids.whereType<String>().take(60)) {
      if (!isXPostId(id) || posts.containsKey(id)) continue;
      // Decode the standard X Snowflake timestamp without using JS number shifts.
      final time = (BigInt.parse(id) >> 22).toInt() + 1288834974657;
      final date = DateTime.fromMillisecondsSinceEpoch(time, isUtc: true);
      if (date.isAfter(maximumDate)) continue;
      final title = titles is Map ? titles[id] : null;
      final photo = publicInformationImage(photos is Map ? photos[id] : null);
      posts[id] = BoardPost(
        id: '$officialXPostPrefix$id',
        xPostId: id,
        tag: BoardPostTag.info,
        title: title is String ? title.trim() : '',
        titleTranslations: readBoardTitleTranslations(
            titleTranslations is Map ? titleTranslations[id] : null),
        summary: '',
        content: '',
        author: '@$key',
        date: date,
        sourceUrl: 'https://x.com/$key/status/$id',
        imageUrl: photo != null &&
                photo.host == 'pbs.twimg.com' &&
                !photo.hasPort &&
                _xPhotoPath.hasMatch(photo.path)
            ? photo.toString()
            : null,
        informationGenre: genre.name,
      );
    }
  }
  return (
    accounts: Map.unmodifiable(accounts),
    posts: posts.values.toList(growable: false)
  );
}

bool isPublishedInformationId(String id) =>
    id.startsWith(_publicInformationPrefix);

Uri? publicInformationImage(Object? raw) {
  if (raw is! String) return null;
  final value = raw.trim();
  if (value.length > 2048) return null;
  final uri = Uri.tryParse(value);
  if (uri?.scheme == 'https' && uri!.host.isNotEmpty && uri.userInfo.isEmpty) {
    return uri;
  }
  if (RegExp(r'^assets/info_images/[a-z0-9_-]+\.(png|jpe?g|webp|gif)$',
          caseSensitive: false)
      .hasMatch(value)) {
    return uri;
  }
  return null;
}

/// Entries in the public artifact have been approved for release. The input
/// never supplies reaction counters or account information.
List<BoardPost> parsePublishedInformation(String source) {
  final json = jsonDecode(source);
  if (json is! Map || json['version'] != 1 || json['posts'] is! List) {
    throw const FormatException('Unsupported public information feed');
  }
  final posts = <String, BoardPost>{};
  for (final item in json['posts'] as List) {
    if (item is! Map) continue;
    final id = item['id'];
    final title = item['title'];
    final content = item['content'];
    final category = item['category'] ?? 'info';
    final source = item['sourceUrl'];
    final dateValue = item['publishedAt'];
    final genreValue = item['genre'];
    final genre =
        genreValue is String ? InformationGenre.fromName(genreValue) : null;
    final date = dateValue is String ? DateTime.tryParse(dateValue) : null;
    final url = source is String ? Uri.tryParse(source) : null;
    if (id is! String ||
        !RegExp(r'^[a-z0-9_-]{1,120}$').hasMatch(id) ||
        title is! String ||
        title.trim().isEmpty ||
        content is! String ||
        content.trim().isEmpty ||
        (category != 'notice' && category != 'info') ||
        date == null ||
        (category == 'info' &&
            (url == null ||
                url.scheme != 'https' ||
                url.host.isEmpty ||
                url.userInfo.isNotEmpty))) {
      continue;
    }
    final safeSource =
        url?.scheme == 'https' && url!.host.isNotEmpty && url.userInfo.isEmpty
            ? url
            : null;
    posts[id] = BoardPost(
      id: '$_publicInformationPrefix$id',
      tag: category == 'notice' ? BoardPostTag.notice : BoardPostTag.info,
      informationGenre: genre?.name,
      title: title.trim(),
      titleTranslations: readBoardTitleTranslations(item['titleTranslations']),
      summary:
          item['summary'] is String ? (item['summary'] as String).trim() : '',
      content: content.trim(),
      author: safeSource?.host ?? '관리자',
      date: date,
      sourceUrl: safeSource?.toString(),
      imageUrl: publicInformationImage(item['imageUrl'])?.toString(),
    );
  }
  return posts.values.toList(growable: false);
}
