/// Performance optimization utilities
///
/// This file contains utility functions and classes to improve app performance
/// including widget optimization, memory management, and efficient operations.

import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Debouncer utility for performance optimization
///
/// Usage:
/// ```dart
/// final debouncer = Debouncer(milliseconds: 500);
/// debouncer.run(() => performExpensiveOperation());
/// ```
class Debouncer {
  final int milliseconds;
  Timer? _timer;

  Debouncer({required this.milliseconds});

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  void dispose() {
    _timer?.cancel();
  }
}

/// Throttler utility for performance optimization
///
/// Usage:
/// ```dart
/// final throttler = Throttler(milliseconds: 100);
/// throttler.run(() => performFrequentOperation());
/// ```
class Throttler {
  final int milliseconds;
  Timer? _timer;
  bool _isReady = true;

  Throttler({required this.milliseconds});

  void run(VoidCallback action) {
    if (!_isReady) return;

    _isReady = false;
    action();

    _timer = Timer(Duration(milliseconds: milliseconds), () {
      _isReady = true;
    });
  }

  void dispose() {
    _timer?.cancel();
  }
}

/// Optimized list utilities
class ListUtils {
  /// Safely get list or return empty list
  static List<T> listOrEmpty<T>(dynamic list) {
    return (list is List<T>) ? list : <T>[];
  }

  /// Chunk list into smaller lists for better performance
  static List<List<T>> chunk<T>(List<T> list, int chunkSize) {
    final chunks = <List<T>>[];
    for (int i = 0; i < list.length; i += chunkSize) {
      chunks.add(list.sublist(
          i, i + chunkSize > list.length ? list.length : i + chunkSize));
    }
    return chunks;
  }

  /// Remove duplicates efficiently
  static List<T> removeDuplicates<T>(List<T> list) {
    return list.toSet().toList();
  }
}

/// Memory optimization utilities
class MemoryUtils {
  /// Dispose multiple controllers at once
  static void disposeControllers(List<ChangeNotifier> controllers) {
    for (final controller in controllers) {
      controller.dispose();
    }
  }

  /// Dispose multiple streams at once
  static void disposeStreams(List<StreamSubscription> subscriptions) {
    for (final subscription in subscriptions) {
      subscription.cancel();
    }
  }
}

/// Widget performance optimization utilities
class WidgetUtils {
  /// Create optimized separator for lists
  static Widget separator({
    double height = 0,
    double width = 0,
    Color? color,
  }) {
    return SizedBox(
      height: height,
      width: width,
      child: color != null ? ColoredBox(color: color) : null,
    );
  }

  /// Create optimized empty widget
  static const Widget empty = SizedBox.shrink();

  /// Create optimized loading indicator
  static Widget loadingIndicator({
    double size = 24,
    Color? color,
  }) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: color != null ? AlwaysStoppedAnimation(color) : null,
      ),
    );
  }
}

/// Performance monitoring utilities (development only)
class PerformanceMonitor {
  static final Map<String, Stopwatch> _stopwatches = {};

  /// Start timing an operation
  static void startTimer(String name) {
    if (!kDebugMode) return;
    _stopwatches[name] = Stopwatch()..start();
  }

  /// Stop timing and log results
  static void stopTimer(String name) {
    if (!kDebugMode) return;
    final stopwatch = _stopwatches[name];
    if (stopwatch != null) {
      stopwatch.stop();
      debugPrint('⏱️ $name took: ${stopwatch.elapsedMilliseconds}ms');
      _stopwatches.remove(name);
    }
  }

  /// Time a function execution
  static T timeFunction<T>(String name, T Function() function) {
    if (!kDebugMode) return function();

    startTimer(name);
    final result = function();
    stopTimer(name);
    return result;
  }

  /// Time an async function execution
  static Future<T> timeAsyncFunction<T>(
      String name, Future<T> Function() function) async {
    if (!kDebugMode) return await function();

    startTimer(name);
    final result = await function();
    stopTimer(name);
    return result;
  }
}

/// Optimized text utilities
class TextUtils {
  /// Check if string is null or empty efficiently
  static bool isNullOrEmpty(String? text) {
    return text?.isEmpty ?? true;
  }

  /// Truncate text with ellipsis
  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  /// Capitalize first letter
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
}

/// Image optimization utilities
class ImageOptimizationUtils {
  /// Get optimized cache key for images
  static String getCacheKey(String url, {double? width, double? height}) {
    final dimensions =
        width != null && height != null ? '_${width}x$height' : '';
    return '${url.hashCode}$dimensions';
  }

  /// Calculate optimal image dimensions
  static Size calculateOptimalSize(Size originalSize, Size containerSize) {
    final aspectRatio = originalSize.width / originalSize.height;

    if (containerSize.width / aspectRatio <= containerSize.height) {
      return Size(containerSize.width, containerSize.width / aspectRatio);
    } else {
      return Size(containerSize.height * aspectRatio, containerSize.height);
    }
  }
}
