import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

class CloudArchiveConfig {
  static const _url = String.fromEnvironment(
    'DEOKIVE_SUPABASE_URL',
    defaultValue: 'https://syugcefurxkdsuiakzsa.supabase.co',
  );
  // The project publishable key is used by the browser. RLS protects user rows.
  static const _key = String.fromEnvironment(
    'DEOKIVE_SUPABASE_PUBLISHABLE_KEY',
    defaultValue: 'sb_publishable_DKCpLy0f9GUYcCg80JFgpg_WcIDUjpi',
  );

  static bool get configured =>
      kIsWeb &&
      _allowsBrowserOrigin &&
      (Uri.tryParse(_url)?.isScheme('https') ?? false) &&
      _key.startsWith('sb_publishable_');

  static bool get _allowsBrowserOrigin {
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
    if (!configured) return;
    await Supabase.initialize(url: _url, publishableKey: _key);
  }

  static PostgrestClient accountRest(String accessToken) => PostgrestClient(
        '${_url.replaceFirst(RegExp(r'/+$'), '')}/rest/v1',
        headers: {'apikey': _key, 'Authorization': 'Bearer $accessToken'},
      );
}
