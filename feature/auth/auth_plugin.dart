import 'package:app_name/core/auth/token_provider_provider.dart';
import 'package:app_name/core/network/interceptor/logger_interceptor.dart';
import 'package:app_name/core/plugin/app_plugin.dart';
import 'package:app_name/feature/auth/application/auth_handler_impl.dart';
import 'package:app_name/feature/auth/presentation/providers/auth_providers.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class AuthPlugin implements AppPlugin {
  @override
  List<Override> get overrides => [
        tokenProviderProvider.overrideWith((ref) {
          return ref.watch(authTokenProvider);
        }),
      ];

  @override
  List<Interceptor> createInterceptors(Ref ref) {
    final tokenProvider = ref.watch(tokenProviderProvider);
    final authHandler = ref.watch(authHandlerProvider);

    return [
      AuthInterceptor(tokenProvider),
     /* TokenRefreshInterceptor(
        dio: Dio(),
        tokenProvider: tokenProvider,
        authHandler: authHandler,
      ),*/
    ];
  }
}