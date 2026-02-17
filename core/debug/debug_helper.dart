// ignore_for_file: avoid_print, prefer_interpolation_to_compose_strings

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Debug helper for core functionality
class DebugHelper {
  /// Private constructor
  DebugHelper._();

  /// Check environment setup
  static void checkEnvironmentSetup() {
    if (!kDebugMode) return;

    print('🔧 Debug: Checking environment setup...');
    
    try {
      // Check if dotenv is loaded
      final appName = dotenv.get('APP_NAME', fallback: 'NOT_FOUND');
      print('✅ Debug: dotenv loaded, APP_NAME: $appName');
    } catch (e) {
      print('❌ Debug: dotenv not loaded: $e');
    }

    // Check platform
    print('📱 Debug: Platform: ${Platform.operatingSystem}');
    
    // Check if running in debug mode
    print('🐛 Debug: kDebugMode: $kDebugMode');
    print('🚀 Debug: kReleaseMode: $kReleaseMode');
    print('📊 Debug: kProfileMode: $kProfileMode');
  }

  /// Print app configuration
  static void printAppConfig() {
    if (!kDebugMode) return;

    print('📋 Debug: App Configuration:');
    try {
      print('  - APP_NAME: ${dotenv.get('APP_NAME', fallback: 'NOT_SET')}');
      print('  - ENVIRONMENT: ${dotenv.get('ENVIRONMENT', fallback: 'NOT_SET')}');
      print('  - DESIGN_WIDTH: ${dotenv.get('DESIGN_WIDTH', fallback: 'NOT_SET')}');
      print('  - DESIGN_HEIGHT: ${dotenv.get('DESIGN_HEIGHT', fallback: 'NOT_SET')}');
      print('  - ENABLE_FIREBASE: ${dotenv.get('ENABLE_FIREBASE', fallback: 'NOT_SET')}');
      print('  - ENABLE_LOGGING: ${dotenv.get('ENABLE_LOGGING', fallback: 'NOT_SET')}');
    } catch (e) {
      print('❌ Debug: Error reading config: $e');
    }
  }

  /// Check core module health
  static void checkCoreModuleHealth() {
    if (!kDebugMode) return;

    print('🏥 Debug: Core Module Health Check:');
    
    // List of core files that should exist
    final coreFiles = [
      'lib/core/config/app_config.dart',
      'lib/core/services/app_initialization_service.dart',
      'lib/core/providers/app_providers.dart',
      'lib/core/mixins/keyboard_mixin.dart',
      'lib/core/widgets/my_app.dart',
      'lib/core/widgets/app_builder.dart',
      'lib/core/observers/app_provider_observer.dart',
      'lib/core/core.dart',
    ];

    for (final filePath in coreFiles) {
      final file = File(filePath);
      if (file.existsSync()) {
        print('  ✅ $filePath exists');
      } else {
        print('  ❌ $filePath missing');
      }
    }
  }

  /// Print environment files status
  static void checkEnvironmentFiles() {
    if (!kDebugMode) return;

    print('📄 Debug: Environment Files Check:');
    
    final envFiles = ['.env', '.env.example'];
    
    for (final fileName in envFiles) {
      final file = File(fileName);
      if (file.existsSync()) {
        print('  ✅ $fileName exists');
      } else {
        print('  ❌ $fileName missing');
      }
    }
  }

  /// Run all debug checks
  static void runAllChecks() {
    if (!kDebugMode) return;

    print('\n' + '=' * 50);
    print('🔍 CORE MODULE DEBUG REPORT');
    print('=' * 50);
    
    checkEnvironmentSetup();
    print('');
    
    printAppConfig();
    print('');
    
    checkCoreModuleHealth();
    print('');
    
    checkEnvironmentFiles();
    
    print('=' * 50);
    print('🔍 DEBUG REPORT COMPLETED');
    print('=' * 50 + '\n');
  }
}