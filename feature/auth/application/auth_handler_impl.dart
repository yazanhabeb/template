import 'package:app_name/core/auth/token_provider.dart';
import 'package:app_name/core/auth/token_provider_provider.dart';
import 'package:app_name/core/network/errors/error_handler.dart';
 import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:app_name/core/auth/auth_handler.dart';
import 'package:app_name/core/helper/storage_modul.dart';

import '../../../core/network/interceptor/logger_interceptor.dart';
import '../presentation/providers/auth_providers.dart';

class AuthHandlerImpl implements AuthHandler {
  final StorageService storage;
  final GoRouter router;

  AuthHandlerImpl({
    required this.storage,
    required this.router,
  });

  @override
  Future<void> onLogout() async {
    /// 🧹 1. حذف session
    await storage.clearSession();

    /// 🔄 2. توجيه المستخدم
    router.go('/login');
  }
}

final authInterceptorsProvider = Provider<List<Interceptor>>((ref) {
  final tokenProvider = ref.watch(tokenProviderProvider);
  final authHandler = ref.watch(authHandlerProvider);

  return [
    AuthInterceptor(tokenProvider),
    TokenRefreshInterceptor(
      dio: Dio(),
      tokenProvider: tokenProvider,
      authHandler: authHandler,
    ),
  ];
});

/// =============================
/// 🔹 TOKEN REFRESH INTERCEPTOR 🔥
/// =============================
class TokenRefreshInterceptor extends Interceptor {
  final Dio dio;
  final TokenProvider tokenProvider;
  final AuthHandler authHandler;

  final Dio refreshDio = Dio();

  TokenRefreshInterceptor({
    required this.dio,
    required this.tokenProvider,
    required this.authHandler,
  });

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode != ResponseCode.UNAUTHORISED) {
      return handler.next(err);
    }

    final request = err.requestOptions;

    // منع loop
    if (request.extra['isRetry'] == true) {
      return handler.next(err);
    }

    try {
      final newTokens = await _refreshToken();

      if (newTokens == null) {
        await authHandler.onLogout();
        return handler.next(err);
      }

      // إعادة المحاولة
      request.headers['Authorization'] = 'Bearer ${newTokens.accessToken}';

      request.extra['isRetry'] = true;

      final response = await dio.fetch(request);

      return handler.resolve(response);
    } catch (_) {
      await authHandler.onLogout();
      return handler.next(err);
    }
  }

  Future<_TokenPair?> _refreshToken() async {
    final refreshToken = tokenProvider.refreshToken;

    if (refreshToken == null) return null;

    try {
      final response = await refreshDio.post(
        '/refresh-token', // ❗ endpoint يجي من config لاحقاً
        options: Options(
          headers: {
            'Authorization': 'Bearer $refreshToken',
          },
        ),
      );

      final data = response.data;

      final access = data['data']['token']['accessToken'];
      final refresh = data['data']['token']['refreshToken'];

      await tokenProvider.saveTokens(access, refresh);

      return _TokenPair(access, refresh);
    } catch (_) {
      return null;
    }
  }
}

/// =============================
/// 🔹 TOKEN MODEL (INTERNAL)
/// =============================
class _TokenPair {
  final String accessToken;
  final String refreshToken;

  _TokenPair(this.accessToken, this.refreshToken);
}
