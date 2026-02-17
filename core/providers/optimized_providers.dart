/// Optimized provider patterns for better performance
///
/// This file contains optimized provider patterns that reduce unnecessary rebuilds,
/// improve memory usage, and provide better state management performance.

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import '../utils/performance_utils.dart';

/// Base class for optimized notifiers with automatic disposal
abstract class OptimizedNotifier<T> extends Notifier<T> {
  final List<ChangeNotifier> _disposables = [];
  final List<StreamSubscription> _subscriptions = [];

  /// Register a disposable resource
  void registerDisposable(ChangeNotifier disposable) {
    _disposables.add(disposable);
  }

  /// Register a stream subscription
  void registerSubscription(StreamSubscription subscription) {
    _subscriptions.add(subscription);
  }

  void dispose() {
    // Dispose all registered resources
    MemoryUtils.disposeControllers(_disposables);
    MemoryUtils.disposeStreams(_subscriptions);
  }

  /// Override this instead of build()
  @override
  T build();
}

/// Base class for optimized async notifiers
abstract class OptimizedAsyncNotifier<T> extends AsyncNotifier<T> {
  final List<ChangeNotifier> _disposables = [];
  final List<StreamSubscription> _subscriptions = [];

  /// Register a disposable resource
  void registerDisposable(ChangeNotifier disposable) {
    _disposables.add(disposable);
  }

  /// Register a stream subscription
  void registerSubscription(StreamSubscription subscription) {
    _subscriptions.add(subscription);
  }

  void dispose() {
    // Dispose all registered resources
    MemoryUtils.disposeControllers(_disposables);
    MemoryUtils.disposeStreams(_subscriptions);
  }

  /// Override this instead of build()
  @override
  Future<T> build();
}

/// Optimized family notifier with caching
abstract class OptimizedFamilyNotifier<T, Arg> extends FamilyNotifier<T, Arg> {
  static final Map<String, dynamic> _cache = {};
  final List<ChangeNotifier> _disposables = [];
  final List<StreamSubscription> _subscriptions = [];

  /// Register a disposable resource
  void registerDisposable(ChangeNotifier disposable) {
    _disposables.add(disposable);
  }

  /// Register a stream subscription
  void registerSubscription(StreamSubscription subscription) {
    _subscriptions.add(subscription);
  }

  /// Get cached value if available
  T? getCachedValue(String key) {
    return _cache[key] as T?;
  }

  /// Set cached value
  void setCachedValue(String key, T value) {
    _cache[key] = value;
  }

  /// Clear cache for this provider
  void clearCache() {
    _cache.clear();
  }

  void dispose() {
    // Dispose all registered resources
    MemoryUtils.disposeControllers(_disposables);
    MemoryUtils.disposeStreams(_subscriptions);
  }

  /// Override this instead of build()
  @override
  T build(Arg arg);
}

/// Debounced state provider that reduces unnecessary updates
class DebouncedStateProvider<T> extends StateNotifier<T> {
  final Debouncer _debouncer;

  DebouncedStateProvider(
    super.initialState, {
    int debounceMilliseconds = 300,
  })  : _debouncer = Debouncer(milliseconds: debounceMilliseconds);

  /// Update state with debouncing
  void updateDebounced(T newState) {
    _debouncer.run(() {
      if (mounted) {
        state = newState;
      }
    });
  }

  /// Update state immediately (bypass debouncing)
  void updateImmediate(T newState) {
    if (mounted) {
      state = newState;
    }
  }

  @override
  void dispose() {
    _debouncer.dispose();
    super.dispose();
  }
}

/// Throttled state provider for high-frequency updates
class ThrottledStateProvider<T> extends StateNotifier<T> {
  final Throttler _throttler;

  ThrottledStateProvider(
    T initialState, {
    int throttleMilliseconds = 100,
  })  : _throttler = Throttler(milliseconds: throttleMilliseconds),
        super(initialState);

  /// Update state with throttling
  void updateThrottled(T newState) {
    _throttler.run(() {
      if (mounted) {
        state = newState;
      }
    });
  }

  /// Update state immediately (bypass throttling)
  void updateImmediate(T newState) {
    if (mounted) {
      state = newState;
    }
  }

  @override
  void dispose() {
    _throttler.dispose();
    super.dispose();
  }
}

/// Cached async provider that stores results
class CachedAsyncProvider<T> extends AsyncNotifier<T> {
  static final Map<String, dynamic> _cache = {};
  static final Map<String, DateTime> _cacheTimestamps = {};

  final String cacheKey;
  final Duration cacheDuration;
  final Future<T> Function() dataLoader;

  CachedAsyncProvider({
    required this.cacheKey,
    required this.dataLoader,
    this.cacheDuration = const Duration(minutes: 5),
  });

  @override
  Future<T> build() async {
    // Check cache first
    final cachedValue = _getCachedValue();
    if (cachedValue != null) {
      return cachedValue;
    }

    // Load fresh data
    final data = await PerformanceMonitor.timeAsyncFunction(
      'CachedAsyncProvider: $cacheKey',
      dataLoader,
    );

    // Cache the result
    _setCachedValue(data);

    return data;
  }

  /// Refresh data and update cache
  Future<void> refresh() async {
    state = const AsyncLoading();
    try {
      final data = await dataLoader();
      _setCachedValue(data);
      state = AsyncData(data);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  /// Clear cache for this provider
  void clearCache() {
    _cache.remove(cacheKey);
    _cacheTimestamps.remove(cacheKey);
  }

  T? _getCachedValue() {
    final cachedData = _cache[cacheKey] as T?;
    final timestamp = _cacheTimestamps[cacheKey];

    if (cachedData != null && timestamp != null) {
      final age = DateTime.now().difference(timestamp);
      if (age < cacheDuration) {
        return cachedData;
      } else {
        // Remove expired cache
        _cache.remove(cacheKey);
        _cacheTimestamps.remove(cacheKey);
      }
    }

    return null;
  }

  void _setCachedValue(T value) {
    _cache[cacheKey] = value;
    _cacheTimestamps[cacheKey] = DateTime.now();
  }
}

/// Optimized list provider with pagination support
class OptimizedListProvider<T> extends AsyncNotifier<List<T>> {
  final Future<List<T>> Function(int page, int limit) dataLoader;
  final int pageSize;

  List<T> _items = [];
  int _currentPage = 0;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  OptimizedListProvider({
    required this.dataLoader,
    this.pageSize = 20,
  });

  @override
  Future<List<T>> build() async {
    return loadInitial();
  }

  /// Load initial data
  Future<List<T>> loadInitial() async {
    _currentPage = 0;
    _hasMore = true;
    _isLoadingMore = false;

    final items = await PerformanceMonitor.timeAsyncFunction(
      'OptimizedListProvider.loadInitial',
      () => dataLoader(0, pageSize),
    );

    _items = items;
    _hasMore = items.length >= pageSize;

    return _items;
  }

  /// Load more items (pagination)
  Future<void> loadMore() async {
    if (!_hasMore || _isLoadingMore) return;

    _isLoadingMore = true;

    try {
      final newItems = await PerformanceMonitor.timeAsyncFunction(
        'OptimizedListProvider.loadMore',
        () => dataLoader(_currentPage + 1, pageSize),
      );

      _currentPage++;
      _items.addAll(newItems);
      _hasMore = newItems.length >= pageSize;

      state = AsyncData(_items);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    } finally {
      _isLoadingMore = false;
    }
  }

  /// Refresh the entire list
  Future<void> refresh() async {
    state = const AsyncLoading();
    try {
      final items = await loadInitial();
      state = AsyncData(items);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  /// Add item to the list
  void addItem(T item) {
    _items.insert(0, item);
    state = AsyncData(_items);
  }

  /// Remove item from the list
  void removeItem(T item) {
    _items.remove(item);
    state = AsyncData(_items);
  }

  /// Update item in the list
  void updateItem(T oldItem, T newItem) {
    final index = _items.indexOf(oldItem);
    if (index != -1) {
      _items[index] = newItem;
      state = AsyncData(_items);
    }
  }

  // Getters
  bool get hasMore => _hasMore;
  bool get isLoadingMore => _isLoadingMore;
  int get currentPage => _currentPage;
  int get itemCount => _items.length;
}

/// Provider utilities for common patterns
class ProviderUtils {
  /// Create a debounced provider
  static Provider<DebouncedStateProvider<T>> debouncedProvider<T>(
    T initialValue, {
    int debounceMs = 300,
  }) {
    return Provider((ref) {
      final provider = DebouncedStateProvider(initialValue,
          debounceMilliseconds: debounceMs);
      ref.onDispose(() => provider.dispose());
      return provider;
    });
  }

  /// Create a throttled provider
  static Provider<ThrottledStateProvider<T>> throttledProvider<T>(
    T initialValue, {
    int throttleMs = 100,
  }) {
    return Provider((ref) {
      final provider = ThrottledStateProvider(initialValue,
          throttleMilliseconds: throttleMs);
      ref.onDispose(() => provider.dispose());
      return provider;
    });
  }

  /// Create a cached async provider
  static AsyncNotifierProvider<CachedAsyncProvider<T>, T>
      cachedAsyncProvider<T>(
    String cacheKey,
    Future<T> Function() dataLoader, {
    Duration cacheDuration = const Duration(minutes: 5),
  }) {
    return AsyncNotifierProvider<CachedAsyncProvider<T>, T>(() {
      return CachedAsyncProvider(
        cacheKey: cacheKey,
        dataLoader: dataLoader,
        cacheDuration: cacheDuration,
      );
    });
  }
}
