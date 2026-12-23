import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;

import '../config/cloud_archive_config.dart';

final _shareId = RegExp(
    r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$');
final _catalogPhoto = RegExp(r'^assets/catalog_images/[0-9a-f]{20}\.webp$');

class WishPreview {
  final String name;
  final String? asset;
  final Uint8List? photo;

  const WishPreview._(this.name, this.asset, this.photo);

  factory WishPreview(String name, String? imagePath, [Uint8List? custom]) {
    final asset = imagePath != null && _catalogPhoto.hasMatch(imagePath)
        ? imagePath
        : null;
    if (custom == null) return WishPreview._(name, asset, null);
    final decoded = img.decodeImage(custom, frame: 0);
    if (decoded == null) throw const FormatException('Unsupported photo');
    final source = img.bakeOrientation(decoded);
    final scaled = img.copyResize(
      source,
      width: source.width >= source.height ? 240 : null,
      height: source.height > source.width ? 240 : null,
      interpolation: img.Interpolation.average,
    );
    // Copy just the pixels, without EXIF, GPS or comments.
    final clean = img.Image.fromBytes(
        width: scaled.width,
        height: scaled.height,
        bytes: scaled.getBytes(order: img.ChannelOrder.rgb).buffer,
        numChannels: 3);
    return WishPreview._(name, null, img.encodeJpg(clean, quality: 78));
  }

  factory WishPreview.fromJson(Map<String, dynamic> row) {
    final name = row['name'] as String;
    if (row['photo'] == null) return WishPreview(name, row['asset'] as String?);
    final bytes = base64Decode(row['photo'] as String);
    final info = img.JpegDecoder().startDecode(bytes);
    if (info == null || info.width > 240 || info.height > 240) {
      return WishPreview(name, null);
    }
    return WishPreview._(name, null, bytes);
  }

  Map<String, String> toJson() => {
        'name': name,
        if (asset != null) 'asset': asset!,
        if (photo != null) 'photo': base64Encode(photo!),
      };
}

class WishlistLink {
  final String id;
  final DateTime expires;
  final Duration lifetime;
  final List<WishPreview> items;
  final _age = Stopwatch()..start();

  WishlistLink._(this.id, this.expires, this.lifetime, this.items);

  Duration get remaining => lifetime - _age.elapsed;
  Uri url(Uri base) => base.replace(query: 'wishlist=1', fragment: 'wish=$id');

  static String? parse(Uri uri) {
    if (!uri.fragment.startsWith('wish=')) return null;
    final id = uri.fragment.substring(5);
    return _shareId.hasMatch(id) ? id : null;
  }
}

typedef WishRpc = Future<http.Response> Function(String, Map<String, dynamic>);

class WishlistApi {
  final WishRpc rpc;
  const WishlistApi({this.rpc = CloudArchiveConfig.wishlistRpc});

  Future<WishlistLink?> _call(
      String function, Map<String, dynamic> data) async {
    final watch = Stopwatch()..start();
    final response = await rpc(function, data);
    if (response.statusCode != 200) throw StateError('Wishlist RPC failed');
    final raw = utf8.decode(response.bodyBytes).trim();
    if (raw.isEmpty || raw == 'null') return null;
    final result = jsonDecode(raw) as Map<String, dynamic>;
    final expires = DateTime.parse(result['expires'] as String);
    final remaining =
        expires.difference(DateTime.parse(result['now'] as String)) -
            watch.elapsed;
    if (remaining <= Duration.zero) return null;
    final id = result['id'] as String;
    if (!_shareId.hasMatch(id)) throw const FormatException('Invalid link');
    return WishlistLink._(id, expires.toLocal(), remaining, [
      for (final entry in result['entries'] as List? ?? const [])
        WishPreview.fromJson(entry as Map<String, dynamic>),
    ]);
  }

  Future<WishlistLink?> manage(String owner,
      {int? hours, List<WishPreview>? items, bool stop = false}) {
    return _call('manage_wishlist', {
      'p_owner': owner,
      'p_action': stop
          ? 'stop'
          : items == null
              ? 'status'
              : 'publish',
      if (hours != null) 'p_hours': hours,
      if (items != null) 'p_entries': items.map((e) => e.toJson()).toList(),
    });
  }

  Future<WishlistLink?> read(String id, {bool statusOnly = false}) =>
      _call('read_wishlist', {'p_id': id, 'p_status': statusOnly});
}
