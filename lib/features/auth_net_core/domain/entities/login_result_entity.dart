class LoginResultEntity {
  final bool success;
  final String? tokenType;
  final String? accessToken;
  final int? expiresIn;
  final String? refreshToken;
  final NetCoreUserEntity? user;
  final String? errorMessage;

  const LoginResultEntity({
    this.success = false,
    this.tokenType,
    this.accessToken,
    this.expiresIn,
    this.refreshToken,
    this.user,
    this.errorMessage,
  });

  LoginResultEntity copyWith({
    bool? success,
    String? tokenType,
    String? accessToken,
    int? expiresIn,
    String? refreshToken,
    NetCoreUserEntity? user,
    String? errorMessage,
  }) {
    return LoginResultEntity(
      success: success ?? this.success,
      tokenType: tokenType ?? this.tokenType,
      accessToken: accessToken ?? this.accessToken,
      expiresIn: expiresIn ?? this.expiresIn,
      refreshToken: refreshToken ?? this.refreshToken,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginResultEntity &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          tokenType == other.tokenType &&
          accessToken == other.accessToken &&
          expiresIn == other.expiresIn &&
          refreshToken == other.refreshToken &&
          user == other.user &&
          errorMessage == other.errorMessage;

  @override
  int get hashCode => Object.hash(success, tokenType, accessToken, expiresIn, refreshToken, user, errorMessage);
}

class NetCoreUserEntity {
  final String? displayName;
  final String? email;

  const NetCoreUserEntity({this.displayName, this.email});

  NetCoreUserEntity copyWith({String? displayName, String? email}) {
    return NetCoreUserEntity(displayName: displayName ?? this.displayName, email: email ?? this.email);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NetCoreUserEntity &&
          runtimeType == other.runtimeType &&
          displayName == other.displayName &&
          email == other.email;

  @override
  int get hashCode => Object.hash(displayName, email);
}
