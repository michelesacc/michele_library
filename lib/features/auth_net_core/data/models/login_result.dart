import 'mobile_access_response.dart';

/// Categorized outcomes for `loginWithCredentials`.
enum LoginFailureReason {
  none,
  validationError,
  invalidCredentials,
  emailNotConfirmed,
  lockedOut,
  unauthorizedRole,
  networkError,
  timeout,
  serverError,
  invalidResponse,
  unknown,
}

/// Result returned to the UI after attempting login.
class LoginResult {
  final bool isSuccess;
  final LoginFailureReason failureReason;
  final MobileAccessResponse? access;
  final String? errorMessage;

  const LoginResult._({required this.isSuccess, required this.failureReason, this.access, this.errorMessage});

  factory LoginResult.success(MobileAccessResponse access) =>
      LoginResult._(isSuccess: true, failureReason: LoginFailureReason.none, access: access);

  factory LoginResult.failure(LoginFailureReason reason, String message) =>
      LoginResult._(isSuccess: false, failureReason: reason, errorMessage: message);
}
