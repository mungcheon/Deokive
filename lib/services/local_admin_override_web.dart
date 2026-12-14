import 'package:flutter/foundation.dart';

bool get localAdminOverrideEnabled =>
    kDebugMode &&
    const {'localhost', '127.0.0.1', '::1'}.contains(Uri.base.host);

bool get localAdminForceSessionEnabled {
  return false;
}
