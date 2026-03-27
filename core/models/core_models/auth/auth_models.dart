class AuthSession {
  final String? accessToken;
  final String? refreshToken;
  final Map<String, dynamic>? user;

  AuthSession({
    this.accessToken,
    this.refreshToken,
    this.user,
  });
}