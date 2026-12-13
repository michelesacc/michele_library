import '../../domain/entities/login_result_entity.dart';

/// Response model for ASP.NET Core login authentication.
class LoginResponse {
  final bool? success;
  final String? tokenType;
  final String? accessToken;
  final int? expiresIn;
  final String? refreshToken;
  final NetCoreUser? user;
  final bool? requiresTwoFactor;
  final String? errorMessage;
  final String? title;

  const LoginResponse({
    this.success,
    this.tokenType,
    this.accessToken,
    this.expiresIn,
    this.refreshToken,
    this.user,
    this.requiresTwoFactor,
    this.errorMessage,
    this.title,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json['success'] as bool?,
      tokenType: json['tokenType'] as String?,
      accessToken: json['accessToken'] as String?,
      expiresIn: json['expiresIn'] as int?,
      refreshToken: json['refreshToken'] as String?,
      user: json['user'] != null && json['user'] is Map<String, dynamic>
          ? NetCoreUser.fromJson(json['user'] as Map<String, dynamic>)
          : null,
      requiresTwoFactor: json['requiresTwoFactor'] as bool?,
      errorMessage: json['errorMessage'] as String?,
      title: json['title'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (success != null) 'success': success,
      if (tokenType != null) 'tokenType': tokenType,
      if (accessToken != null) 'accessToken': accessToken,
      if (expiresIn != null) 'expiresIn': expiresIn,
      if (refreshToken != null) 'refreshToken': refreshToken,
      if (user != null) 'user': user!.toJson(),
      if (requiresTwoFactor != null) 'requiresTwoFactor': requiresTwoFactor,
      if (title != null) 'title': title,
    };
  }

  LoginResponse copyWith({
    bool? success,
    String? tokenType,
    String? accessToken,
    int? expiresIn,
    String? refreshToken,
    NetCoreUser? user,
    bool? requiresTwoFactor,
    String? errorMessage,
    String? title,
  }) {
    return LoginResponse(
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

  LoginResultEntity toEntity() {
    return LoginResultEntity(
      success: success ?? false,
      tokenType: tokenType,
      accessToken: accessToken,
      expiresIn: expiresIn,
      refreshToken: refreshToken,
      user: user?.toEntity(),
      requiresTwoFactor: requiresTwoFactor ?? false,
      errorMessage: errorMessage,
      title: title,
    );
  }

  factory LoginResponse.fromEntity(LoginResultEntity entity) {
    return LoginResponse(
      success: entity.success,
      tokenType: entity.tokenType,
      accessToken: entity.accessToken,
      expiresIn: entity.expiresIn,
      refreshToken: entity.refreshToken,
      user: entity.user != null ? NetCoreUser.fromEntity(entity.user!) : null,
      requiresTwoFactor: entity.requiresTwoFactor,
      errorMessage: entity.errorMessage,
      title: entity.title,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginResponse &&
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

/// User details contained in [LoginResponse].
class NetCoreUser {
  final String? displayName;
  final String? email;

  const NetCoreUser({this.displayName, this.email});

  factory NetCoreUser.fromJson(Map<String, dynamic> json) {
    return NetCoreUser(displayName: json['displayName'] as String?, email: json['email'] as String?);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{if (displayName != null) 'displayName': displayName, if (email != null) 'email': email};
  }

  NetCoreUser copyWith({String? displayName, String? email}) {
    return NetCoreUser(displayName: displayName ?? this.displayName, email: email ?? this.email);
  }

  NetCoreUserEntity toEntity() {
    return NetCoreUserEntity(displayName: displayName, email: email);
  }

  factory NetCoreUser.fromEntity(NetCoreUserEntity entity) {
    return NetCoreUser(displayName: entity.displayName, email: entity.email);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NetCoreUser &&
          runtimeType == other.runtimeType &&
          displayName == other.displayName &&
          email == other.email;

  @override
  int get hashCode => Object.hash(displayName, email);
}
