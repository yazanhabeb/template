/// Optimized utility functions for better performance and type safety
///
/// This file contains commonly used utility functions that are optimized
/// for performance and provide better type safety.

/// Safely get list or return empty list with proper type safety
List<T> listOrEmpty<T>(dynamic list) {
  if (list == null) return <T>[];
  if (list is List<T>) return list;
  if (list is List) {
    // Try to cast each element
    try {
      return list.cast<T>();
    } catch (e) {
      return <T>[];
    }
  }
  return <T>[];
}

/// Safely get string or return empty string
String stringOrEmpty(dynamic value) {
  return value?.toString() ?? '';
}

/// Safely get int or return default value
int intOrDefault(dynamic value, [int defaultValue = 0]) {
  if (value == null) return defaultValue;
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) {
    return int.tryParse(value) ?? defaultValue;
  }
  return defaultValue;
}

/// Safely get double or return default value
double doubleOrDefault(dynamic value, [double defaultValue = 0.0]) {
  if (value == null) return defaultValue;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is String) {
    return double.tryParse(value) ?? defaultValue;
  }
  return defaultValue;
}

/// Safely get bool or return default value
bool boolOrDefault(dynamic value, [bool defaultValue = false]) {
  if (value == null) return defaultValue;
  if (value is bool) return value;
  if (value is String) {
    final lower = value.toLowerCase();
    if (lower == 'true' || lower == '1') return true;
    if (lower == 'false' || lower == '0') return false;
  }
  if (value is int) {
    return value != 0;
  }
  return defaultValue;
}

/// Safely get map or return empty map
Map<K, V> mapOrEmpty<K, V>(dynamic map) {
  if (map == null) return <K, V>{};
  if (map is Map<K, V>) return map;
  if (map is Map) {
    try {
      return map.cast<K, V>();
    } catch (e) {
      return <K, V>{};
    }
  }
  return <K, V>{};
}
