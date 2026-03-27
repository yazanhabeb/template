abstract class AuthHandler {
  /// يتم استدعاؤه عند:
  /// - انتهاء صلاحية التوكن
  /// - فشل refresh token
  /// - logout إجباري
  Future<void> onLogout();
}