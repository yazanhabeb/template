import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'token_provider.dart';

final tokenProviderProvider = Provider<TokenProvider>((ref) {
  return EmptyTokenProvider();
});

class EmptyTokenProvider implements TokenProvider {
  @override
  String? get accessToken => null;

  @override
  String? get refreshToken => null;

  @override
  Future<void> clear() async {}

  @override
  Future<void> saveTokens(String access, String refresh) async {}
}
