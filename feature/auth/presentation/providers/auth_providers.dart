import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app_name/core/auth/auth_handler.dart';
import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/route/app_router.dart';

import '../../application/auth_handler_impl.dart';
import 'package:app_name/core/auth/token_provider.dart';

final authHandlerProvider = Provider<AuthHandler>((ref) {
  final storage = ref.watch(storageServiceProvider);
  final router = ref.watch(appRouterProvider);

  return AuthHandlerImpl(
    storage: storage,
    router: router,
  );
});

final authTokenProvider = Provider<TokenProvider>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return AuthTokenProvider(storage);
});

class AuthTokenProvider implements TokenProvider {
  final StorageService storage;

  AuthTokenProvider(this.storage);

  @override
  String? get accessToken => storage.getSession()?.accessToken;

  @override
  String? get refreshToken => storage.getSession()?.refreshToken;

  @override
  Future<void> saveTokens(String access, String refresh) async {
    final current = storage.getSession();

    await storage.saveSession(
      AuthSession(
        accessToken: access,
        refreshToken: refresh,
        user: current?.user,
      ),
    );
  }

  @override
  Future<void> clear() async {
    await storage.clearSession();
  }
}
