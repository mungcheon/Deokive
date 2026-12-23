import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/app_strings.dart';
import '../models/goods_item.dart';
import '../services/wishlist_share.dart';

class WishlistShareScreen extends StatefulWidget {
  const WishlistShareScreen({
    super.key,
    required this.items,
    required this.nameFor,
    required this.ownerKey,
    this.api = const WishlistApi(),
    required this.enabled,
  });

  final List<GoodsItem> items;
  final String Function(GoodsItem) nameFor;
  final Future<String> Function() ownerKey;
  final WishlistApi api;
  final bool enabled;

  @override
  State<WishlistShareScreen> createState() => _WishlistShareScreenState();
}

class _WishlistShareScreenState extends State<WishlistShareScreen> {
  int _hours = 24;
  bool _photos = false;
  bool _busy = false;
  bool _failed = false;
  final _omitted = <String>{};
  WishlistLink? _link;
  Timer? _expiry;

  @override
  void initState() {
    super.initState();
    if (widget.enabled) _manage();
  }

  @override
  void dispose() {
    _expiry?.cancel();
    super.dispose();
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _manage({bool publish = false, bool stop = false}) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      final owner = await widget.ownerKey();
      List<WishPreview>? snapshot;
      if (publish) {
        if (widget.items.length - _omitted.length > 500) {
          throw const FormatException();
        }
        snapshot = [];
        var size = 2;
        for (final item in widget.items) {
          if (_omitted.contains(item.id)) continue;
          if (!mounted) return;
          final name = widget.nameFor(item).trim();
          if (name.isEmpty || name.runes.length > 500) {
            throw const FormatException();
          }
          final entry = WishPreview(
              name, item.imageUrl, _photos ? item.imageBytes : null);
          size += utf8.encode(jsonEncode(entry.toJson())).length + 12;
          if (size > 2097152) throw const FormatException();
          snapshot.add(entry);
          if (entry.photo != null) await Future<void>.delayed(Duration.zero);
        }
        if (!mounted) return;
      }
      final link = await widget.api.manage(owner,
          stop: stop, items: snapshot, hours: publish ? _hours : null);
      if (!mounted) return;
      if (publish && link == null) throw StateError('Missing link');
      _expiry?.cancel();
      _link = link;
      if (link != null) {
        _expiry = Timer(link.remaining, () => setState(() => _link = null));
      }
    } on FormatException {
      if (mounted) _message(context.l10n.wishLimit);
    } catch (_) {
      _failed = true;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final count = widget.items.length - _omitted.length;
    final link = _link;
    return Scaffold(
      appBar: AppBar(title: Text(l.wishShare)),
      body: SafeArea(
          child: Center(
              child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 540),
        child: _busy
            ? const Center(child: CircularProgressIndicator())
            : _failed
                ? _ShareMessage(text: l.wishError, retry: () => _manage())
                : link != null
                    ? _active(link)
                    : ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          if (!widget.enabled)
                            Card(
                                child: ListTile(
                                    leading:
                                        const Icon(Icons.cloud_off_rounded),
                                    title: Text(l.wishUnavailable))),
                          if (widget.items.isEmpty)
                            Text(l.wishEmpty)
                          else ...[
                            Text(l.wishInfo),
                            const SizedBox(height: 20),
                            Text(l.wishDuration,
                                style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            SegmentedButton<int>(
                              segments: [
                                for (final h in [1, 6, 24])
                                  ButtonSegment(
                                      value: h, label: Text(l.wishHours(h)))
                              ],
                              selected: {_hours},
                              showSelectedIcon: false,
                              onSelectionChanged: (value) =>
                                  setState(() => _hours = value.single),
                            ),
                            if (widget.items
                                .any((item) => item.imageBytes != null))
                              SwitchListTile.adaptive(
                                contentPadding: EdgeInsets.zero,
                                title: Text(l.wishPhotos),
                                subtitle: Text(l.wishPhotoNote),
                                value: _photos,
                                onChanged: (v) => setState(() => _photos = v),
                              ),
                            const SizedBox(height: 16),
                            FilledButton.icon(
                                onPressed:
                                    !widget.enabled || count == 0 || count > 500
                                        ? null
                                        : () => _manage(publish: true),
                                icon: const Icon(Icons.link_rounded),
                                label: Text(l.wishPublish)),
                            if (count > 500) Text(l.wishLimit),
                            const SizedBox(height: 8),
                            Text(l.wishSaveWarning,
                                style: Theme.of(context).textTheme.bodySmall),
                            const Divider(height: 32),
                            Row(children: [
                              Expanded(
                                  child: Text(l.wishPreview(count),
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium)),
                              TextButton(
                                  onPressed: () => setState(() {
                                        if (count == widget.items.length) {
                                          _omitted.addAll(widget.items
                                              .map((item) => item.id));
                                        } else {
                                          _omitted.clear();
                                        }
                                      }),
                                  child: Text(count == widget.items.length
                                      ? l.collectionDeselectAll
                                      : l.collectionSelectAll)),
                            ]),
                            for (final item in widget.items)
                              CheckboxListTile(
                                contentPadding: EdgeInsets.zero,
                                secondary: _Photo(
                                    WishPreview(
                                        widget.nameFor(item), item.imageUrl),
                                    original: _photos ? item.imageBytes : null),
                                title: Text(widget.nameFor(item)),
                                value: !_omitted.contains(item.id),
                                onChanged: (v) => setState(() {
                                  if (v == true) {
                                    _omitted.remove(item.id);
                                  } else {
                                    _omitted.add(item.id);
                                  }
                                }),
                              ),
                          ],
                        ],
                      ),
      ))),
    );
  }

  Widget _active(WishlistLink link) {
    final l = context.l10n;
    final url = link.url(Uri.base).toString();
    return ListView(padding: const EdgeInsets.all(24), children: [
      Center(
          child: QrImageView(
              data: url,
              size: 224,
              padding: const EdgeInsets.all(18),
              backgroundColor: Colors.white,
              semanticsLabel: l.wishShare)),
      const SizedBox(height: 18),
      _Deadline(link),
      const SizedBox(height: 12),
      SelectableText(url, textAlign: TextAlign.center),
      const SizedBox(height: 20),
      FilledButton.icon(
          onPressed: () async {
            final box = context.findRenderObject() as RenderBox;
            try {
              await Share.share(url,
                  sharePositionOrigin:
                      box.localToGlobal(Offset.zero) & box.size);
            } catch (_) {
              if (mounted) _message(l.wishCopy);
            }
          },
          icon: const Icon(Icons.ios_share_rounded),
          label: Text(l.wishSend)),
      OutlinedButton.icon(
          onPressed: () async {
            try {
              await Clipboard.setData(ClipboardData(text: url));
              if (mounted) _message(l.wishCopied);
            } catch (_) {
              if (mounted) _message(l.wishCopy);
            }
          },
          icon: const Icon(Icons.copy_rounded),
          label: Text(l.wishCopy)),
      const Divider(height: 30),
      TextButton.icon(
          style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error),
          onPressed: () => _manage(stop: true),
          icon: const Icon(Icons.link_off_rounded),
          label: Text(l.wishStop)),
      Text(l.wishSaveWarning,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall),
    ]);
  }
}

class _Deadline extends StatelessWidget {
  const _Deadline(this.link);
  final WishlistLink link;

  @override
  Widget build(BuildContext context) {
    final m = MaterialLocalizations.of(context);
    final date = m.formatMediumDate(link.expires);
    final time = m.formatTimeOfDay(TimeOfDay.fromDateTime(link.expires));
    return Text(context.l10n.wishUntil('$date $time'),
        textAlign: TextAlign.center,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.bold));
  }
}

class _Photo extends StatelessWidget {
  const _Photo(this.item, {this.original});
  final WishPreview item;
  final Uint8List? original;

  @override
  Widget build(BuildContext context) {
    final bytes = original ?? item.photo;
    Widget fallback() =>
        const Center(child: Icon(Icons.favorite_border_rounded));
    return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SizedBox.square(
          dimension: 54,
          child: bytes != null
              ? Image.memory(bytes,
                  cacheWidth: 160, errorBuilder: (_, __, ___) => fallback())
              : item.asset != null
                  ? Image.asset(item.asset!,
                      errorBuilder: (_, __, ___) => fallback())
                  : fallback(),
        ));
  }
}

class _ShareMessage extends StatelessWidget {
  const _ShareMessage({required this.text, this.retry});
  final String text;
  final VoidCallback? retry;
  @override
  Widget build(BuildContext context) => Center(
      child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.link_off_rounded, size: 40),
            const SizedBox(height: 16),
            Text(text, textAlign: TextAlign.center),
            if (retry != null)
              TextButton(onPressed: retry, child: Text(context.l10n.retry)),
          ])));
}

class WishlistViewer extends StatefulWidget {
  const WishlistViewer(
      {super.key, required this.id, this.api = const WishlistApi()});
  final String? id;
  final WishlistApi api;
  @override
  State<WishlistViewer> createState() => _WishlistViewerState();
}

class _WishlistViewerState extends State<WishlistViewer>
    with WidgetsBindingObserver {
  Timer? _expiry, _poll;
  WishlistLink? _link;
  bool _loading = true, _failed = false;
  int _request = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _fetch();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _fetch();
    } else if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused) {
      _clear();
      setState(() => _loading = true);
    }
  }

  void _clear() {
    _request++;
    _expiry?.cancel();
    _poll?.cancel();
    _link = null;
  }

  Future<void> _fetch({bool check = false}) async {
    final id = widget.id;
    if (id == null) {
      setState(() => _loading = false);
      return;
    }
    final request = ++_request;
    if (!check) {
      setState(() {
        _failed = false;
        _loading = true;
      });
    }
    try {
      final result = await widget.api.read(id, statusOnly: check);
      if (!mounted || request != _request) return;
      if (result == null) {
        _clear();
      } else {
        if (!check) _link = result;
        _expiry?.cancel();
        _expiry = Timer(
            result.remaining,
            () => setState(() {
                  _clear();
                  _loading = false;
                }));
        _poll?.cancel();
        _poll = Timer(const Duration(seconds: 20), () => _fetch(check: true));
      }
    } catch (_) {
      if (!mounted || request != _request) return;
      _clear();
      _failed = true;
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final link = _link;
    return Scaffold(
      appBar: AppBar(title: Text(l.wishlistFolderName), centerTitle: true),
      body: SafeArea(
          child: Center(
              child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _failed
                ? _ShareMessage(text: l.wishError, retry: () => _fetch())
                : link == null
                    ? _ShareMessage(text: l.wishClosed)
                    : Column(children: [
                        Padding(
                            padding: const EdgeInsets.all(18),
                            child: _Deadline(link)),
                        Expanded(
                            child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: link.items.length,
                          separatorBuilder: (_, __) => const Divider(),
                          itemBuilder: (context, index) {
                            final item = link.items[index];
                            return ListTile(
                                leading: _Photo(item), title: Text(item.name));
                          },
                        )),
                      ]),
      ))),
    );
  }
}
