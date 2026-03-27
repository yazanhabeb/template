import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Application configuration using environment variables
class AppConfig {
  /// Safe method to get environment variables with fallback
  static String _getEnv(String key, String fallback) {
    try {
      return dotenv.get(key, fallback: fallback);
    } catch (e) {
      return fallback;
    }
  }

  /// Safe method to get boolean environment variables
  static bool _getBoolEnv(String key, bool fallback) {
    try {
      return dotenv.get(key, fallback: fallback.toString()).toLowerCase() ==
          'true';
    } catch (e) {
      return fallback;
    }
  }

  /// Safe method to get integer environment variables
  static int _getIntEnv(String key, int fallback) {
    try {
      return int.parse(dotenv.get(key, fallback: fallback.toString()));
    } catch (e) {
      return fallback;
    }
  }

  /// Safe method to get double environment variables
  static double _getDoubleEnv(String key, double fallback) {
    try {
      return double.parse(dotenv.get(key, fallback: fallback.toString()));
    } catch (e) {
      return fallback;
    }
  }

  static String get appName => _getEnv('APP_NAME', 'Thikra');
  static String get appVersion => _getEnv('APP_VERSION', '1.0.0');
  static String get environment => _getEnv('ENVIRONMENT', 'development');

  // API Configuration
  static String get apiBaseUrl =>
      _getEnv('API_BASE_URL', 'https://api.example.com');
  static int get apiTimeout => _getIntEnv('API_TIMEOUT', 30000);
  static String get host =>
      _getEnv('HOST', 'https');
        static String get scheme =>
      _getEnv('SCHEME', 'api.example.com');

  // Firebase Configuration
  static bool get enableFirebase => _getBoolEnv('ENABLE_FIREBASE', false);
  static String get firebaseProjectId => _getEnv('FIREBASE_PROJECT_ID', '');

  // Feature Flags
  static bool get enableLogging => _getBoolEnv('ENABLE_LOGGING', true);
  static bool get enableAnalytics => _getBoolEnv('ENABLE_ANALYTICS', false);

  // UI Configuration
  static double get designWidth => _getDoubleEnv('DESIGN_WIDTH', 393.0);
  static double get designHeight => _getDoubleEnv('DESIGN_HEIGHT', 852.0);

  // Environment checks
  static bool get isProduction => environment == 'production';
  static bool get isDevelopment => environment == 'development';
  static bool get isStaging => environment == 'staging';
}
