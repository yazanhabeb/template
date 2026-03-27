import 'package:app_name/core/theme/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';

import '../config/app_config.dart';
 
/// Service responsible for initializing the application
class AppInitializationService {
  /// Initialize all app services and configurations
  static Future<void> initializeApp() async {
    WidgetsFlutterBinding.ensureInitialized();

    // ✅ Load ENV safely
    try {
      await dotenv.load(fileName: "assets/env/.env");

      if (!dotenv.isInitialized) {
        throw Exception("ENV not initialized");
      }

      if (kDebugMode) {
        debugPrint('✅ Environment configuration loaded successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('⚠️ .env not found, fallback to defaults');
        debugPrint('Error: $e');
      }

      /// 🔥 في production يفضل ترمي Exception
      /// throw Exception("ENV file is required");
    }
     
    // ✅ Localization
    await EasyLocalization.ensureInitialized();
    if (kDebugMode) {
      debugPrint('✅ Localization initialized successfully');
    }

    // ✅ System UI
    _configureSystemUI();
    if (kDebugMode) {
      debugPrint('✅ System UI configured successfully');
    }

    // ✅ Storage
    await GetStorage.init();
    if (kDebugMode) {
      debugPrint('✅ Storage initialized successfully');
    }

    // ✅ Firebase (optional)
    if (AppConfig.enableFirebase) {
      await _initializeFirebase();
      if (kDebugMode) {
        debugPrint('✅ Firebase initialized successfully');
      }
    } else {
      if (kDebugMode) {
        debugPrint('⏭️ Firebase skipped (disabled)');
      }
    }

    if (kDebugMode) {
      debugPrint('🎉 App initialization completed!\n');
    }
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
      // TODO: enable when ready
      // await Firebase.initializeApp();
    } catch (e) {
      if (AppConfig.enableLogging && kDebugMode) {
        debugPrint('❌ Firebase init failed: $e');
      }
    }
  }

  /// Create provider container with observers
  static ProviderContainer createProviderContainer() {
    final observers = <ProviderObserver>[];

    if (AppConfig.isDevelopment) {
      observers.add(AppProviderObserver());
    }

    return ProviderContainer(observers: observers);
  }

  /// Supported locales
  static List<Locale> get supportedLocales => const [
        Locale('en'),
        Locale('ar'),
      ];

  /// Fallback locale
  static Locale get fallbackLocale => const Locale('en');

  /// Translations path
  static String get translationsPath => 'assets/translations';
}

/// 🔥 Clean + Modern Riverpod Observer (NO DUPLICATION)
base class AppProviderObserver extends ProviderObserver {
  static const _ignoredProviders = {
    'LoggerProvider',
  };

  @override
  void didAddProvider(ProviderObserverContext context, Object? value) {
    if (!kDebugMode) return;

    final name = context.provider.name ?? context.provider.runtimeType;

    if (_ignoredProviders.contains(name)) return;

    debugPrint('''
{
  "📦 Provider Added": "$name",
  "🟢 Initial Value": "$value"
}
''');
  }

  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    if (!kDebugMode) return;

    final name = context.provider.name ?? context.provider.runtimeType;

    if (_ignoredProviders.contains(name)) return;

    debugPrint('🔄 Provider Updated: [$name]');

    if (newValue is AsyncValue) {
      _logAsyncValue(newValue);
    } else {
      debugPrint('   ⬅️ From: $previousValue');
      debugPrint('   ➡️ To:   $newValue');
    }

    debugPrint('------------------------------------------------------------');
  }

  @override
  void didDisposeProvider(ProviderObserverContext context) {
    if (!kDebugMode) return;

    final name = context.provider.name ?? context.provider.runtimeType;

    if (_ignoredProviders.contains(name)) return;

    debugPrint('🗑️ Provider Disposed: $name');
  }

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    if (!kDebugMode) return;

    final name = context.provider.name ?? context.provider.runtimeType;

    debugPrint('❌ Provider Failed: $name');
    debugPrint('🚨 Error: $error');

    /// clickable stacktrace
    debugPrint('📍 StackTrace:');
    debugPrint(stackTrace.toString());

    debugPrint('------------------------------------------------------------');
  }

  /// Handle AsyncValue nicely
  void _logAsyncValue(AsyncValue value) {
    value.when(
      data: (data) => debugPrint('   ✅ Data: $data'),
      error: (e, s) {
        debugPrint('   ❌ Error: $e');
        debugPrint('   🔗 Source: ${s.toString().split('\n').first}');
      },
      loading: () => debugPrint('   ⏳ Loading...'),
    );
  }
}
