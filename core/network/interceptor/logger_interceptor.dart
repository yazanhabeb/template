import 'package:app_name/core/auth/token_provider.dart';
 import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

/// =============================
/// 🔹 LOGGER INTERCEPTOR
/// =============================
class LoggerInterceptor extends Interceptor {
  final Logger logger;

  LoggerInterceptor()
      : logger = Logger(
          printer: PrettyPrinter(
            methodCount: 0,
            dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
          ),
        );

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logger.i('${options.method} ${options.uri}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.d(
      'STATUS: ${response.statusCode}\nDATA: ${response.data}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.e(
      'ERROR: ${err.requestOptions.uri}\n${err.message}',
    );
    handler.next(err);
  }
}

/// =============================
/// 🔹 AUTH INTERCEPTOR
/// =============================
class AuthInterceptor extends Interceptor {
  final TokenProvider tokenProvider;

  AuthInterceptor(this.tokenProvider);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = tokenProvider.accessToken;

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }
}

