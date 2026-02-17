// ignore_for_file: unnecessary_overrides
import 'package:device_preview/device_preview.dart';
 import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
 
import 'package:easy_localization/easy_localization.dart';

// Core imports
import 'core/core.dart';

/// Main application entry point
void main() async {
  await AppInitializationService.initializeApp();

  runApp(
    _createApp(),
     
  );
}

/// Create the main app widget with proper configuration
Widget _createApp() {
  final container = AppInitializationService.createProviderContainer();

  return UncontrolledProviderScope(
    container: container,
    child: EasyLocalization(
      supportedLocales: AppInitializationService.supportedLocales,
      path: AppInitializationService.translationsPath,
      startLocale: AppInitializationService.fallbackLocale,
      fallbackLocale: AppInitializationService.fallbackLocale,
      child: const MyApp(),
    ),
  );
}
