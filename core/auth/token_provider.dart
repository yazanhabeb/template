abstract class TokenProvider {
  String? get accessToken;
  String? get refreshToken;

  Future<void> saveTokens(String access, String refresh);
  Future<void> clear();
}