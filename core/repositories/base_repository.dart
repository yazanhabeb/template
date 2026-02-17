/// Base repository with optimized patterns
///
/// This file provides a base repository class with built-in caching,
/// error handling, and performance optimizations.

import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../network/optimized_dio_client.dart';
import '../utils/performance_utils.dart';
import '../models/generic_data.dart';

/// Result wrapper for repository operations
sealed class RepositoryResult<T> {
  const RepositoryResult();
}

class RepositorySuccess<T> extends RepositoryResult<T> {
  final T data;
  final bool fromCache;

  const RepositorySuccess(this.data, {this.fromCache = false});
}

class RepositoryError<T> extends RepositoryResult<T> {
  final String message;
  final int? statusCode;
  final dynamic originalError;

  const RepositoryError(this.message, {this.statusCode, this.originalError});
}

class RepositoryLoading<T> extends RepositoryResult<T> {
  const RepositoryLoading();
}

/// Base repository class with optimized patterns
abstract class BaseRepository {
  final OptimizedDioClient _client = OptimizedDioClient.instance;
  final Map<String, dynamic> _cache = {};
  final Map<String, DateTime> _cacheTimestamps = {};
  final Map<String, Completer<dynamic>> _pendingRequests = {};

  /// Cache duration for different types of data
  Duration get defaultCacheDuration => const Duration(minutes: 5);
  Duration get longCacheDuration => const Duration(hours: 1);
  Duration get shortCacheDuration => const Duration(minutes: 1);

  /// Get data with caching support
  Future<RepositoryResult<T>> getCachedData<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Duration? cacheDuration,
    T Function(dynamic)? fromJson,
    bool forceRefresh = false,
  }) async {
    final cacheKey = _generateCacheKey(endpoint, queryParameters);

    // Check for pending request to avoid duplicates
    if (_pendingRequests.containsKey(cacheKey)) {
      try {
        final result = await _pendingRequests[cacheKey]!.future;
        return RepositorySuccess<T>(result, fromCache: false);
      } catch (e) {
        return _handleError<T>(e);
      }
    }

    // Check cache if not forcing refresh
    if (!forceRefresh) {
      final cachedResult = _getCachedData<T>(cacheKey, cacheDuration);
      if (cachedResult != null) {
        return RepositorySuccess<T>(cachedResult, fromCache: true);
      }
    }

    // Create completer for pending request
    final completer = Completer<T>();
    _pendingRequests[cacheKey] = completer;

    try {
      final response = await PerformanceMonitor.timeAsyncFunction(
        'Repository GET: $endpoint',
        () => _client.get(endpoint, queryParameters: queryParameters),
      );

      T result;
      if (fromJson != null) {
        result = fromJson(response.data);
      } else {
        result = response.data as T;
      }

      // Cache the result
      _setCachedData(cacheKey, result, cacheDuration);

      // Complete pending request
      completer.complete(result);
      _pendingRequests.remove(cacheKey);

      return RepositorySuccess<T>(result);
    } catch (e) {
      completer.completeError(e);
      _pendingRequests.remove(cacheKey);
      return _handleError<T>(e);
    }
  }

  /// Post data with optimized error handling
  Future<RepositoryResult<T>> postData<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await PerformanceMonitor.timeAsyncFunction(
        'Repository POST: $endpoint',
        () => _client.post(
          endpoint,
          data: data,
          queryParameters: queryParameters,
        ),
      );

      T result;
      if (fromJson != null) {
        result = fromJson(response.data);
      } else {
        result = response.data as T;
      }

      return RepositorySuccess<T>(result);
    } catch (e) {
      return _handleError<T>(e);
    }
  }

  /// Put data with optimized error handling
  Future<RepositoryResult<T>> putData<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await PerformanceMonitor.timeAsyncFunction(
        'Repository PUT: $endpoint',
        () => _client.put(
          endpoint,
          data: data,
          queryParameters: queryParameters,
        ),
      );

      T result;
      if (fromJson != null) {
        result = fromJson(response.data);
      } else {
        result = response.data as T;
      }

      return RepositorySuccess<T>(result);
    } catch (e) {
      return _handleError<T>(e);
    }
  }

  /// Delete data with optimized error handling
  Future<RepositoryResult<T>> deleteData<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await PerformanceMonitor.timeAsyncFunction(
        'Repository DELETE: $endpoint',
        () => _client.delete(
          endpoint,
          data: data,
          queryParameters: queryParameters,
        ),
      );

      T result;
      if (fromJson != null) {
        result = fromJson(response.data);
      } else {
        result = response.data as T;
      }

      return RepositorySuccess<T>(result);
    } catch (e) {
      return _handleError<T>(e);
    }
  }

  /// Get paginated data with optimized caching
  Future<RepositoryResult<List<T>>> getPaginatedData<T>(
    String endpoint, {
    required int page,
    required int limit,
    Map<String, dynamic>? additionalParams,
    T Function(dynamic)? fromJson,
    Duration? cacheDuration,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
      ...?additionalParams,
    };

    try {
      final result = await getCachedData<GenericData>(
        endpoint,
        queryParameters: queryParams,
        cacheDuration: cacheDuration ?? shortCacheDuration,
        fromJson: (data) => GenericData.fromJson(data),
      );

      if (result is RepositorySuccess<GenericData>) {
        final items = ListUtils.listOrEmpty<dynamic>(result.data.data);
        final convertedItems = fromJson != null
            ? items.map((item) => fromJson(item)).toList()
            : items.cast<T>();

        return RepositorySuccess<List<T>>(
          convertedItems,
          fromCache: result.fromCache,
        );
      } else if (result is RepositoryError<GenericData>) {
        return RepositoryError<List<T>>(
          result.message,
          statusCode: result.statusCode,
          originalError: result.originalError,
        );
      }

      return   RepositoryError<List<T>>('Unknown error occurred');
    } catch (e) {
      return _handleError<List<T>>(e);
    }
  }

  /// Upload file with progress tracking
  Future<RepositoryResult<T>> uploadFile<T>(
    String endpoint,
    String filePath, {
    String fieldName = 'file',
    Map<String, dynamic>? additionalData,
    T Function(dynamic)? fromJson,
    ProgressCallback? onProgress,
  }) async {
    try {
      final response = await PerformanceMonitor.timeAsyncFunction(
        'Repository UPLOAD: $endpoint',
        () => _client.uploadFile(
          endpoint,
          File(filePath),
          fieldName: fieldName,
          additionalData: additionalData,
          onSendProgress: onProgress,
        ),
      );

      T result;
      if (fromJson != null) {
        result = fromJson(response.data);
      } else {
        result = response.data as T;
      }

      return RepositorySuccess<T>(result);
    } catch (e) {
      return _handleError<T>(e);
    }
  }

  /// Generate cache key
  String _generateCacheKey(String endpoint, Map<String, dynamic>? params) {
    final paramsString =
        params?.entries.map((e) => '${e.key}=${e.value}').join('&') ?? '';
    return '$endpoint?$paramsString';
  }

  /// Get cached data if valid
  T? _getCachedData<T>(String cacheKey, Duration? cacheDuration) {
    final cachedData = _cache[cacheKey];
    final timestamp = _cacheTimestamps[cacheKey];

    if (cachedData != null && timestamp != null) {
      final age = DateTime.now().difference(timestamp);
      final duration = cacheDuration ?? defaultCacheDuration;

      if (age < duration) {
        return cachedData as T;
      } else {
        // Remove expired cache
        _cache.remove(cacheKey);
        _cacheTimestamps.remove(cacheKey);
      }
    }

    return null;
  }

  /// Set cached data
  void _setCachedData(String cacheKey, dynamic data, Duration? cacheDuration) {
    // Limit cache size to prevent memory issues
    if (_cache.length > 200) {
      _clearOldestCache();
    }

    _cache[cacheKey] = data;
    _cacheTimestamps[cacheKey] = DateTime.now();
  }

  /// Clear oldest cache entries
  void _clearOldestCache() {
    final sortedEntries = _cacheTimestamps.entries.toList()
      ..sort((a, b) => a.value.compareTo(b.value));

    // Remove oldest 25% of entries
    final removeCount = (sortedEntries.length * 0.25).ceil();
    for (int i = 0; i < removeCount; i++) {
      final key = sortedEntries[i].key;
      _cache.remove(key);
      _cacheTimestamps.remove(key);
    }
  }

  /// Handle errors consistently
  RepositoryError<T> _handleError<T>(dynamic error) {
    if (error is DioException) {
      final statusCode = error.response?.statusCode;
      String message;

      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          message =
              'Connection timeout. Please check your internet connection.';
          break;
        case DioExceptionType.badResponse:
          message = _extractErrorMessage(error.response?.data) ??
              'Server error occurred (${statusCode ?? 'Unknown'})';
          break;
        case DioExceptionType.cancel:
          message = 'Request was cancelled';
          break;
        case DioExceptionType.connectionError:
          message = 'No internet connection available';
          break;
        default:
          message = error.message ?? 'An unexpected error occurred';
      }

      return RepositoryError<T>(
        message,
        statusCode: statusCode,
        originalError: error,
      );
    }

    return RepositoryError<T>(
      error.toString(),
      originalError: error,
    );
  }

  /// Extract error message from response
  String? _extractErrorMessage(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      return responseData['message'] as String? ??
          responseData['error'] as String? ??
          responseData['msg'] as String?;
    }
    return null;
  }

  /// Clear all cache
  void clearCache() {
    _cache.clear();
    _cacheTimestamps.clear();
  }

  /// Clear specific cache entry
  void clearCacheEntry(String endpoint, [Map<String, dynamic>? params]) {
    final cacheKey = _generateCacheKey(endpoint, params);
    _cache.remove(cacheKey);
    _cacheTimestamps.remove(cacheKey);
  }

  /// Get cache statistics
  Map<String, dynamic> getCacheStats() {
    return {
      'cached_entries': _cache.length,
      'pending_requests': _pendingRequests.length,
      'cache_size_mb': _calculateCacheSize(),
    };
  }

  double _calculateCacheSize() {
    // Rough estimation of cache size in MB
    return (_cache.length * 1024) / (1024 * 1024);
  }
}
