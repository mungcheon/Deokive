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

bool isPublishedInformationId(String id) =>
    id.startsWith(_publicInformationPrefix);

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
        genre == null ||
        date == null ||
        url == null ||
        url.scheme != 'https' ||
        url.host.isEmpty ||
        url.userInfo.isNotEmpty) {
      continue;
    }
    posts[id] = BoardPost(
      id: '$_publicInformationPrefix$id',
      tag: BoardPostTag.info,
      informationGenre: genre.name,
      title: title.trim(),
      summary:
          item['summary'] is String ? (item['summary'] as String).trim() : '',
      content: content.trim(),
      author: url.host,
      date: date,
      sourceUrl: url.toString(),
    );
  }
  return posts.values.toList(growable: false);
}
