import 'package:dio/dio.dart';
import 'package:michele_library/features/auth_net_core/domain/token_storage_repository.dart';

class AuthInterceptorImpl extends QueuedInterceptor {
  final TokenStorageRepository _tokenStorage;
  // Used to trigger refresh request without infinite interceptor loops
  final Dio _dio;
  final String _refreshUrl;

  AuthInterceptorImpl({
    required this._tokenStorage,
    required this._dio,
    required this._refreshUrl,
  });

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _tokenStorage.accessToken;
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Intercept 401 Unauthorized errors
    if (err.response?.statusCode == 401 && _tokenStorage.refreshToken != null) {
      try {
        final refreshed = await _refreshToken();
        if (refreshed) {
          // Retry the original request with the new access token
          final options = err.requestOptions;
          options.headers['Authorization'] =
              'Bearer ${_tokenStorage.accessToken}';

          final response = await _dio.fetch(options);
          return handler.resolve(response);
        }
      } catch (e) {
        // Refresh failed (e.g. refresh token expired) -> force logout
        await _tokenStorage.clearTokens();
      }
    }
    handler.next(err);
  }

  Future<bool> _refreshToken() async {
    final refreshToken = _tokenStorage.refreshToken;
    if (refreshToken == null) return false;

    // Use a clean Dio instance or separate endpoint path to avoid infinite interceptor loop
    final response = await _dio.post(
      _refreshUrl,
      data: {'refreshToken': refreshToken},
      options: Options(headers: {'RequiresToken': false}),
    );

    if (response.statusCode == 200 && response.data != null) {
      final newAccessToken = response.data['accessToken'];
      final newRefreshToken = response.data['refreshToken'];

      await _tokenStorage.saveTokens(
        accessToken: newAccessToken,
        refreshToken: newRefreshToken,
      );
      return true;
    }
    return false;
  }
}
