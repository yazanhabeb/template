import 'package:app_name/core/network/interceptor/logger_interceptor.dart';
import 'package:app_name/core/plugin/plugin_registry.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/helper/storage_modul.dart';

/// =============================
/// 🔹 API CONFIG
/// =============================
class ApiConfig {
  final String? token;
  final String locale;
  final String? fcmToken;

  ApiConfig({
    required this.locale,
    this.token,
    this.fcmToken,
  });
}

/// =============================
/// 🔹 API CLIENT
/// =============================
class ApiClient {
  final Dio dio;
  final ApiConfig config;
  final List<Interceptor> interceptors;

  ApiClient(
      {required this.dio, required this.config, this.interceptors = const []}) {
    _init();
  }

  void _init() {
    dio.options = BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: _buildHeaders(),
    );

    dio.interceptors.clear();
    dio.interceptors.addAll(interceptors);
  }

  Map<String, dynamic> _buildHeaders() {
    return {
      'Accept': 'application/json',
      'Accept-Language': config.locale,
      if (config.fcmToken != null) 'Fcm-Token': config.fcmToken,
      if (config.token != null) 'Authorization': 'Bearer ${config.token}',
    };
  }

  /// =============================
  /// 🔹 METHODS
  /// =============================

  Future<Response> get(
    Uri uri, {
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    dynamic data,
  }) {
    return dio.getUri(
      uri,
      data: data,
      options: options,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  Future<Response> post(
    Uri uri, {
    dynamic data,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) {
    return dio.postUri(
      uri,
      data: data,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  Future<Response> put(
    Uri uri, {
    dynamic data,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) {
    return dio.putUri(
      uri,
      data: data,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  Future<Response> delete(
    Uri uri, {
    dynamic data,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return dio.deleteUri(
      uri,
      data: data,
      options: options,
      cancelToken: cancelToken,
    );
  }
}

/// =============================
/// 🔹 CONFIG PROVIDER 🔥
/// =============================
final apiConfigProvider = Provider<ApiConfig>((ref) {
  final storage = ref.watch(storageServiceProvider);

  final session = storage.getSession();

  final locale = storage.storage.getValue('currentLocale') ?? 'en';

  final fcmToken = storage.storage.getValue('fcmToken');

  return ApiConfig(
    token: session?.accessToken,
    locale: locale,
    fcmToken: fcmToken,
  );
});

/// =============================
/// 🔹 API CLIENT PROVIDER 🔥
/// =============================
final apiClientProvider = Provider<ApiClient>((ref) {
  final config = ref.watch(apiConfigProvider);
  final interceptors = ref.watch(apiInterceptorsProvider);

  return ApiClient(
    dio: Dio(),
    config: config,
    interceptors: interceptors,
  );
});

final apiInterceptorsProvider = Provider<List<Interceptor>>((ref) {
  final plugins = PluginRegistry.plugins;

  return plugins.expand((plugin) => plugin.createInterceptors(ref)).toList();
});
