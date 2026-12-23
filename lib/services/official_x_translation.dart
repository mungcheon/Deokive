import 'dart:convert';

import 'package:html/dom.dart';
import 'package:html/parser.dart';
import 'package:http/http.dart' as http;

import '../data/board_posts.dart';
import '../data/information_feed.dart';
import 'free_translation_service.dart';

/// Fetches the public post from X at view time. The HTML is parsed as inert
/// text and neither the original nor the translation is persisted by the app.
Future<String?> translateOfficialXPost(BoardPost post, String language) async {
  final id = post.xPostId;
  if (id == null || !isXPostId(id)) return null;
  final url = Uri.https('publish.x.com', '/oembed', {
    'url': 'https://x.com/i/status/$id',
    'omit_script': 'true',
    'hide_thread': 'true',
    'dnt': 'true',
  });
  final response = await http.get(url).timeout(const Duration(seconds: 10));
  if (response.statusCode != 200) {
    throw const FormatException('X post unavailable');
  }
  final data = jsonDecode(utf8.decode(response.bodyBytes));
  if (data is! Map ||
      data['html'] is! String ||
      data['author_url'] is! String) {
    throw const FormatException('Invalid X post response');
  }
  final author = Uri.tryParse(data['author_url'] as String);
  if (author == null ||
      !{'x.com', 'twitter.com'}.contains(author.host) ||
      author.pathSegments.isEmpty ||
      '@${author.pathSegments.first.toLowerCase()}' !=
          post.author.toLowerCase()) {
    throw const FormatException('Unexpected X author');
  }
  final body =
      parseFragment(data['html'] as String).querySelector('blockquote p');
  if (body == null) throw const FormatException('X post has no text');
  for (final br in body.querySelectorAll('br')) {
    br.replaceWith(Text('\n'));
  }
  final text = body.text.trim();
  final source = body.attributes['lang']?.toLowerCase();
  if (text.isEmpty ||
      source == language.toLowerCase() ||
      source == language.split('_').first && source != 'zh') {
    return null;
  }
  final service = FreeTranslationService();
  try {
    final translated = await service.translateText(text, language,
        sourceHint: source == null || source == 'und' || source.startsWith('zh')
            ? null
            : source);
    if (translated.trim().isEmpty) {
      throw const FormatException('Empty translation');
    }
    return translated.trim() == text ? null : translated;
  } finally {
    service.dispose();
  }
}
