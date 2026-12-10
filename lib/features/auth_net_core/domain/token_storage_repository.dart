abstract class TokenStorageRepository {
  String? get accessToken;
  String? get refreshToken;
  bool get isAuthenticated;

  /// Load tokens into memory cache on app startup
  Future<void> init();

  /// Save new tokens to cache and secure disk storage
  Future<void> saveTokens({required String accessToken, String? refreshToken});

  /// Clear all tokens on sign-out or session expiry
  Future<void> clearTokens();

  /// Clear all tokens on sign-out or session expiry
  Future<void> logout();
}
