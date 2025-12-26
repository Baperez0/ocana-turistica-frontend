class AppConstants {
  // App Info
  static const String appName = 'Ocaña Turística';
  static const String appVersion = '1.0.0';

  // Storage Keys
  static const String keyToken = 'auth_token';
  static const String keyUser = 'user_data';
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguage = 'language';

  // Pagination
  static const int pageSize = 20;
  static const int initialPage = 0;

  // Map Configuration
  static const double defaultLatitude = 8.2391;
  static const double defaultLongitude = -73.3518;
  static const double defaultZoom = 14.0;
  static const double nearbyRadius = 5.0; // km

  // Image Configuration
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const int imageQuality = 80;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
}
