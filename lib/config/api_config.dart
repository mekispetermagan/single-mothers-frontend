import 'package:flutter/foundation.dart';

class ApiConfig {
  static const String _prodBaseUrl = 'https://single-mothers.mekis.dev';
  static const String _linuxWebDevBaseUrl = 'http://localhost:5001';
  static const String _phoneDevBaseUrl = 'http://188.214.122.83:5001';

  static String get baseUrl {
    if (kDebugMode) {
      if (kIsWeb) return _linuxWebDevBaseUrl;
      switch (defaultTargetPlatform) {
        case TargetPlatform.android:
        case TargetPlatform.iOS:
          return _phoneDevBaseUrl;
        case TargetPlatform.linux:
        case TargetPlatform.macOS:
        case TargetPlatform.windows:
          // return _prodBaseUrl; // to test with production backend
          return _linuxWebDevBaseUrl;
        default:
          return _prodBaseUrl;
      }
    }
    return _prodBaseUrl;
  }

}