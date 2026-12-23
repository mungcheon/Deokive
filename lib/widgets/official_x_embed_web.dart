import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

import '../data/information_feed.dart';

Widget officialXEmbed(String id, String language, String label) {
  if (!isXPostId(id)) return const SizedBox.shrink();
  final lang = switch (language) {
    'ko' || 'ja' => language,
    'zh_Hans' => 'zh-cn',
    'zh_Hant' => 'zh-tw',
    _ => 'en',
  };
  return SizedBox(
    height: 580,
    child: HtmlElementView.fromTagName(
      key: ValueKey('$id:$lang'),
      tagName: 'iframe',
      onElementCreated: (element) {
        final frame = element as web.HTMLIFrameElement;
        frame.title = label;
        frame.referrerPolicy = 'no-referrer';
        frame.setAttribute('sandbox',
            'allow-scripts allow-popups allow-popups-to-escape-sandbox');
        frame.style
          ..width = '100%'
          ..height = '100%'
          ..border = '0';
        frame.setAttribute('srcdoc',
            '''<!doctype html><html lang="$lang"><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="referrer" content="no-referrer">
<style>body{margin:0} blockquote{margin:0 auto} .twitter-tweet{margin-inline:auto!important}</style>
<blockquote class="twitter-tweet" data-dnt="true" data-lang="$lang" data-conversation="none">
<a href="https://x.com/i/status/$id" target="_blank" rel="noopener noreferrer">X</a>
</blockquote><script async src="https://platform.x.com/widgets.js" charset="utf-8"></script></html>''');
      },
    ),
  );
}
