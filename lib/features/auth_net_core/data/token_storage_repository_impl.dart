import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/token_storage_repository.dart';

class TokenStorageRepositoryImpl extends TokenStorageRepository {
  static const _keyAccessToken = 'access_token';
  static const _keyRefreshToken = 'refresh_token';
  static const _keyDisplayNameToken = 'display_name';

  final FlutterSecureStorage _storage;

  // In-memory cache for fast access
  String? _cachedAccessToken;
  String? _cachedRefreshToken;
  String? _cachedDisplayName;

  TokenStorageRepositoryImpl({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(),
            iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
            mOptions: MacOsOptions(usesDataProtectionKeychain: false),
          );

  @override
  String? get accessToken => _cachedAccessToken;

  @override
  String? get refreshToken => _cachedRefreshToken;

  @override
  String? get displayName => _cachedDisplayName;

  @override
  bool get isAuthenticated => (_cachedAccessToken?.trim().isNotEmpty ?? false);

  /// Load tokens into memory cache on app startup
  @override
  Future<void> init() async {
    try {
      _cachedAccessToken = await _storage.read(key: _keyAccessToken);
      _cachedRefreshToken = await _storage.read(key: _keyRefreshToken);
      _cachedDisplayName = await _storage.read(key: _keyDisplayNameToken);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  /// Save new tokens to cache and secure disk storage
  @override
  Future<void> saveTokens({required String accessToken, String? refreshToken, String? displayName}) async {
    try {
      _cachedAccessToken = accessToken;
      await _storage.write(key: _keyAccessToken, value: accessToken);

      if (refreshToken?.trim().isNotEmpty ?? false) {
        _cachedRefreshToken = refreshToken;
        await _storage.write(key: _keyRefreshToken, value: refreshToken);
      }

      if (displayName?.trim().isNotEmpty ?? false) {
        _cachedDisplayName = displayName;
        await _storage.write(key: _keyDisplayNameToken, value: displayName);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  /// Clear all tokens on sign-out or session expiry
  @override
  Future<void> clearTokens() async {
    try {
      _cachedAccessToken = null;
      _cachedRefreshToken = null;
      _cachedDisplayName = null;
      await _storage.delete(key: _keyAccessToken);
      await _storage.delete(key: _keyRefreshToken);
      await _storage.delete(key: _keyDisplayNameToken);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  /// Clear all tokens on sign-out or session expiry
  @override
  Future<void> logout() async {
    return clearTokens();
  }
}
