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

  LoginResultEntity copyWith({
    bool? success,
    String? tokenType,
    String? accessToken,
    int? expiresIn,
    String? refreshToken,
    NetCoreUserEntity? user,
    bool? requiresTwoFactor,
    String? errorMessage,
    String? title,
  }) {
    return LoginResultEntity(
      success: success ?? this.success,
      tokenType: tokenType ?? this.tokenType,
      accessToken: accessToken ?? this.accessToken,
      expiresIn: expiresIn ?? this.expiresIn,
      refreshToken: refreshToken ?? this.refreshToken,
      user: user ?? this.user,
      requiresTwoFactor: requiresTwoFactor ?? this.requiresTwoFactor,
      errorMessage: errorMessage ?? this.errorMessage,
      title: title ?? this.title,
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
          requiresTwoFactor == other.requiresTwoFactor &&
          errorMessage == other.errorMessage &&
          title == other.title;

  @override
  int get hashCode => Object.hash(
    success,
    tokenType,
    accessToken,
    expiresIn,
    refreshToken,
    user,
    requiresTwoFactor,
    errorMessage,
    title,
  );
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
