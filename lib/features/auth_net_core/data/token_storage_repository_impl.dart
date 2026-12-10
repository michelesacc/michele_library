import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:michele_library/features/auth_net_core/domain/token_storage_repository.dart';

class TokenStorageRepositoryImpl extends TokenStorageRepository {
  static const _keyAccessToken = 'access_token';
  static const _keyRefreshToken = 'refresh_token';

  final FlutterSecureStorage _storage;

  // In-memory cache for fast access
  String? _cachedAccessToken;
  String? _cachedRefreshToken;

  TokenStorageRepositoryImpl({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(),
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.first_unlock,
            ),
          );

  @override
  String? get accessToken => _cachedAccessToken;

  @override
  String? get refreshToken => _cachedRefreshToken;

  @override
  bool get isAuthenticated => (_cachedAccessToken?.trim().isNotEmpty ?? false);

  /// Load tokens into memory cache on app startup
  @override
  Future<void> init() async {
    _cachedAccessToken = await _storage.read(key: _keyAccessToken);
    _cachedRefreshToken = await _storage.read(key: _keyRefreshToken);
  }

  /// Save new tokens to cache and secure disk storage
  @override
  Future<void> saveTokens({
    required String accessToken,
    String? refreshToken,
  }) async {
    _cachedAccessToken = accessToken;
    await _storage.write(key: _keyAccessToken, value: accessToken);

    if (refreshToken != null) {
      _cachedRefreshToken = refreshToken;
      await _storage.write(key: _keyRefreshToken, value: refreshToken);
    }
  }

  /// Clear all tokens on sign-out or session expiry
  @override
  Future<void> clearTokens() async {
    _cachedAccessToken = null;
    _cachedRefreshToken = null;
    await _storage.delete(key: _keyAccessToken);
    await _storage.delete(key: _keyRefreshToken);
  }

  /// Clear all tokens on sign-out or session expiry
  @override
  Future<void> logout() async {
    return clearTokens();
  }
}
