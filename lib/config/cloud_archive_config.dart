import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

class CloudArchiveConfig {
  static const _signInRequested =
      bool.fromEnvironment('DEOKIVE_ACCOUNT_SIGN_IN');
  static bool _initialized = false;
  static bool get initialized => _initialized;
  static bool get signInEnabled => _signInRequested && initialized;

  static const _url = String.fromEnvironment(
    'DEOKIVE_SUPABASE_URL',
  );
  // The project publishable key is used by the browser. RLS protects user rows.
  static const _key = String.fromEnvironment(
    'DEOKIVE_SUPABASE_PUBLISHABLE_KEY',
  );

  static bool get configured =>
      kIsWeb && allowsBrowserOrigin && invalidDefines.isEmpty;

  static Future<http.Response> wishlistRpc(
      String function, Map<String, dynamic> payload) {
    if (!configured) throw StateError('Wishlist sharing unavailable');
    return http
        .post(
          Uri.parse(_url).replace(path: '/rest/v1/rpc/$function'),
          headers: {'apikey': _key, 'Content-Type': 'application/json'},
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 12));
  }

  static List<String> get invalidDefines {
    final url = Uri.tryParse(_url);
    return [
      if (url == null ||
          !url.isScheme('https') ||
          url.host.isEmpty ||
          url.userInfo.isNotEmpty ||
          url.hasQuery ||
          url.hasFragment ||
          (url.path.isNotEmpty && url.path != '/') ||
          url.host == 'your-project.supabase.co')
        'DEOKIVE_SUPABASE_URL',
      if (!RegExp(r'^sb_publishable_[A-Za-z0-9_-]+$').hasMatch(_key))
        'DEOKIVE_SUPABASE_PUBLISHABLE_KEY',
    ];
  }

  static bool get allowsBrowserOrigin {
    final origin = Uri.base;
    return origin.scheme == 'https' ||
        (origin.scheme == 'http' &&
            const {'localhost', '127.0.0.1', '::1'}.contains(origin.host));
  }

  static Future<bool> isGoogleSignInEnabled({http.Client? httpClient}) async {
    final uri = Uri.parse(_url).replace(path: '/auth/v1/settings');
    final get = httpClient?.get ?? http.get;
    final response = await get(uri, headers: {'apikey': _key})
        .timeout(const Duration(seconds: 5));
    if (response.statusCode != 200) return false;

    final settings = jsonDecode(response.body);
    final providers = settings is Map ? settings['external'] : null;
    return providers is Map && providers['google'] == true;
  }

  static Future<void> initialize() async {
    if (!_signInRequested || !configured) return;
    try {
      await Supabase.initialize(url: _url, publishableKey: _key);
      _initialized = true;
    } catch (_) {
      debugPrint('Could not initialize account sign-in.');
    }
  }

  static PostgrestClient accountRest(String accessToken) => PostgrestClient(
        '${_url.replaceFirst(RegExp(r'/+$'), '')}/rest/v1',
        headers: {'apikey': _key, 'Authorization': 'Bearer $accessToken'},
      );
}
