import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConfig {
  // Optional compile-time override for mobile/desktop builds:
  // flutter build apk --dart-define=API_BASE_URL=https://your-app.vercel.app/api
  static const String _envBaseUrl = String.fromEnvironment('API_BASE_URL');

  static String get baseUrl {
    if (_envBaseUrl.isNotEmpty) {
      return _envBaseUrl;
    }

    if (kIsWeb) {
      final origin = Uri.base.origin;
      // Local Flutter dev server (flutter run -d chrome) connects to local Laravel
      if (origin.contains('127.0.0.1') || origin.contains('localhost')) {
        return 'http://127.0.0.1:8000/api';
      }
      // Hosted web app (Vercel production / preview) uses same-origin /api rewrite
      return '$origin/api';
    }

    // Mobile / Desktop local dev fallback:
    //   Android emulator: http://10.0.2.2:8000/api
    //   Windows desktop:  http://127.0.0.1:8000/api
    return 'http://127.0.0.1:8000/api';
  }

  static const Duration timeout = Duration(seconds: 15);
}
