class LoginResultEntity {
  final bool success;
  final String? tokenType;
  final String? accessToken;
  final int? expiresIn;
  final String? refreshToken;
  final NetCoreUserEntity? user;
  final bool requiresTwoFactor;
  final String? errorMessage;
  final String? title;

  const LoginResultEntity({
    this.success = false,
    this.tokenType,
    this.accessToken,
    this.expiresIn,
    this.refreshToken,
    this.user,
    this.requiresTwoFactor = false,
    this.errorMessage,
    this.title,
  });
}

class NetCoreUserEntity {
  final String? displayName;
  final String? email;

  const NetCoreUserEntity({this.displayName, this.email});
}
