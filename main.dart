// ignore_for_file: unnecessary_overrides
import 'package:app_name/core/plugin/plugin_registry.dart';
import 'package:app_name/feature/auth/auth_plugin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

// Core imports
import 'core/core.dart';

/// Main application entry point
void main() async {
  await AppInitializationService.initializeApp();

  /// 🔥 سجل plugins هنا
  PluginRegistry.register(AuthPlugin());

  runApp(
    _createApp(),
  );
}

List<Override> buildOverrides() {
  return PluginRegistry.plugins.expand((plugin) => plugin.overrides).toList();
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
      child: ProviderScope(
        overrides: buildOverrides(),
        child: const MyApp(),
      ),
    ),
  );
}
