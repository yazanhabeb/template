import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:logger/logger.dart';

import '../config/app_config.dart';

/// Global keyboard height provider
final keyboardHeightProvider = StateProvider<double>((ref) => 0.0);

/// App lifecycle provider
final appLifecycleProvider =
    StateProvider<AppLifecycleState>((ref) => AppLifecycleState.resumed);

/// Logger provider with environment-based configuration
final loggerProvider = Provider<Logger>((ref) {
  return Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
    level: AppConfig.isDevelopment ? Level.debug : Level.info,
  );
});
