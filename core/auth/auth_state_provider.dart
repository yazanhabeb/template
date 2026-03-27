import 'package:app_name/core/auth/token_provider_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
final appAuthStateProvider =
    StateNotifierProvider<AppAuthNotifier, AppAuthState>((ref) {
  return AppAuthNotifier(ref);
});
class AppAuthNotifier extends StateNotifier<AppAuthState> {
  final Ref ref;

  AppAuthNotifier(this.ref) : super(AppAuthState.loading) {
    _init();
  }

  void _init() {
    final token = ref.read(tokenProviderProvider).accessToken;

    state = token != null
        ? AppAuthState.authenticated
        : AppAuthState.unauthenticated;
  }
}

enum AppAuthState {
    loading,
  authenticated,
  unauthenticated,
}