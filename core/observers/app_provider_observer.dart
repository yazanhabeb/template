import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/misc.dart';
 import 'package:logger/logger.dart';

import '../config/app_config.dart';
/*
/// Provider observer for development debugging
class AppProviderObserver extends ProviderObserver {
  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  @override
  void didAddProvider(
    ProviderBase<Object?> provider,
    Object? value,
    ProviderContainer container,
  ) {
    if (AppConfig.isDevelopment) {
      _logger.d('Provider $provider was initialized with $value');
    }
  }

  @override
  void didDisposeProvider(
    ProviderBase<Object?> provider,
    ProviderContainer container,
  ) {
    if (AppConfig.isDevelopment) {
      _logger.d('Provider $provider was disposed');
    }
  }

  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    if (AppConfig.isDevelopment) {
      _logger.d('Provider $provider updated to $newValue');
    }
  }

  @override
  void providerDidFail(
    ProviderBase<Object?> provider,
    Object error,
    StackTrace stackTrace,
    ProviderContainer container,
  ) {
    // _logger.e('Provider $provider failed',
    //   error: error, stackTrace: stackTrace);
  }
}
*/