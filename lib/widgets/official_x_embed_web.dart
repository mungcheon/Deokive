import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';

import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

import '../data/information_feed.dart';

Widget officialXEmbed(String id, String language, String label,
    {required Widget fallback}) {
  if (!isXPostId(id)) return fallback;
  final lang = switch (language) {
    'ko' || 'ja' => language,
    'zh_Hans' => 'zh-cn',
    'zh_Hant' => 'zh-tw',
    _ => 'en',
  };
  return _OfficialXEmbed(
    key: ValueKey('$id:$lang'),
    id: id,
    language: lang,
    label: label,
    fallback: fallback,
  );
}

class _OfficialXEmbed extends StatefulWidget {
  const _OfficialXEmbed({
    super.key,
    required this.id,
    required this.language,
    required this.label,
    required this.fallback,
  });

  final String id;
  final String language;
  final String label;
  final Widget fallback;

  @override
  State<_OfficialXEmbed> createState() => _OfficialXEmbedState();
}

class _OfficialXEmbedState extends State<_OfficialXEmbed> {
  late final JSFunction _listener;
  web.HTMLIFrameElement? _frame;
  Timer? _timeout;
  double? _height;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _listener = _handleMessage.toJS;
    web.window.addEventListener('message', _listener);
    _timeout = Timer(const Duration(seconds: 15), _showFallback);
  }

  void _showFallback() {
    _timeout?.cancel();
    setState(() => _failed = true);
  }

  void _handleMessage(web.MessageEvent event) {
    final frameWindow = _frame?.contentWindow;
    if (_failed ||
        frameWindow == null ||
        !frameWindow.strictEquals(event.source).toDart) {
      return;
    }
    final data = event.data;
    if (data == null || !data.typeofEquals('string')) return;
    final message = (data as JSString).toDart;
    const prefix = 'deokive-x:';
    if (!message.startsWith(prefix)) return;
    final height = double.tryParse(message.substring(prefix.length));
    if (height != null && height.isFinite && height > 0 && height <= 5000) {
      _timeout?.cancel();
      if (height != _height) setState(() => _height = height);
    }
  }

  @override
  void dispose() {
    _timeout?.cancel();
    web.window.removeEventListener('message', _listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_failed) return widget.fallback;
    final id = widget.id;
    final lang = widget.language;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: _height ?? 1,
          child: HtmlElementView.fromTagName(
            tagName: 'iframe',
            onElementCreated: (element) {
              final frame = _frame = element as web.HTMLIFrameElement;
              frame.title = widget.label;
              frame.referrerPolicy = 'no-referrer';
              frame.setAttribute('sandbox',
                  'allow-scripts allow-same-origin allow-popups allow-popups-to-escape-sandbox');
              frame.style
                ..width = '100%'
                ..height = '100%'
                ..border = '0';
              // A data URL isolates widgets.js from Deokive. The nested post
              // frame retains its X origin to fetch its content and photos.
              final markup =
                  '''<!doctype html><html lang="$lang"><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="referrer" content="no-referrer">
<style>body{margin:0} #post{display:flow-root} .twitter-tweet{margin:0 auto!important}</style>
<div id="post">
<blockquote class="twitter-tweet" data-dnt="true" data-lang="$lang" data-conversation="none">
<a href="https://x.com/i/status/$id" target="_blank" rel="noopener noreferrer"></a>
</blockquote></div>
<script>
const post = document.getElementById('post');
new ResizeObserver(() => {
  const iframe = post.querySelector('iframe');
  if (iframe && iframe.getBoundingClientRect().height > 40) {
    parent.postMessage('deokive-x:' + Math.ceil(post.getBoundingClientRect().height), '*');
  }
}).observe(post);
</script>
<script async src="https://platform.x.com/widgets.js" charset="utf-8"></script></html>''';
              frame.src = Uri.dataFromString(markup,
                      mimeType: 'text/html', encoding: utf8)
                  .toString();
            },
          ),
        ),
        if (_height == null) widget.fallback,
      ],
    );
  }
}
