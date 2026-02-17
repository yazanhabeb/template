import 'package:app_name/core/theme/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';

 import '../config/app_config.dart';
import '../observers/app_provider_observer.dart';
import '../debug/debug_helper.dart';

/// Service responsible for initializing the application
class AppInitializationService {
  /// Initialize all app services and configurations
  static Future<void> initializeApp() async {
     WidgetsFlutterBinding.ensureInitialized();

    // Run debug checks in development
    if (kDebugMode) {
      print('🚀 Initializing   App...');
      DebugHelper.runAllChecks();
    }

    // Load environment configuration with error handling
    try {
      await dotenv.load(fileName: ".env");
      if (kDebugMode) print('✅ Environment configuration loaded successfully');
    } catch (e) {
      if (kDebugMode) {
        print('⚠️  Warning: .env file not found, using default values: $e');
        print('   Make sure .env file exists and is included in pubspec.yaml assets');
      }
      // Continue with default values from AppConfig
    }

    // Initialize localization
    await EasyLocalization.ensureInitialized();
    if (kDebugMode) print('✅ Localization initialized successfully');

    // Configure system UI
    _configureSystemUI();
    if (kDebugMode) print('✅ System UI configured successfully');

    // Initialize storage
    await GetStorage.init();
    if (kDebugMode) print('✅ Storage initialized successfully');

    // Initialize Firebase if enabled
    if (AppConfig.enableFirebase) {
      await _initializeFirebase();
      if (kDebugMode) print('✅ Firebase initialized successfully');
    } else {
      if (kDebugMode) print('⏭️  Firebase initialization skipped (disabled in config)');
    }

    if (kDebugMode) print('🎉 App initialization completed successfully!\n');
  }

  /// Configure system UI overlay style
  static void _configureSystemUI() {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: AppColors.primary,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }

  /// Initialize Firebase services
  static Future<void> _initializeFirebase() async {
    try {
      // TODO: Uncomment when Firebase is properly configured
      // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
      // FirebaseMessaging.onBackgroundMessage(appFirebaseMessagingBackgroundHandler);
      // await startFCM();
    } catch (e) {
      if (AppConfig.enableLogging) {
        if (kDebugMode) {
          print('Firebase initialization failed: $e');
        }
      }
    }
  }

  /// Create provider container with observers
  static ProviderContainer createProviderContainer() {
    final observers = <ProviderObserver>[];

    // Add provider observer for development builds
    if (AppConfig.isDevelopment) {
      observers.add(AppProviderObserver());
    }

    return ProviderContainer(observers: observers);
  }

  /// Get supported locales for the app
  static List<Locale> get supportedLocales => const [
        Locale('en'),
        Locale('ar'),
      ];

  /// Get fallback locale
  static Locale get fallbackLocale => const Locale('en');

  /// Get translations path
  static String get translationsPath => 'assets/translations';
}
