import '../../domain/entities/login_result_entity.dart';

/// Response model for ASP.NET Core login authentication.
class LoginResponse {
  final bool? success;
  final String? tokenType;
  final String? accessToken;
  final int? expiresIn;
  final String? refreshToken;
  final NetCoreUser? user;
  final String? errorMessage;

  const LoginResponse({
    this.success,
    this.tokenType,
    this.accessToken,
    this.expiresIn,
    this.refreshToken,
    this.user,
    this.errorMessage,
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
      errorMessage: json['errorMessage'] as String?,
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
    };
  }

  LoginResponse copyWith({
    bool? success,
    String? tokenType,
    String? accessToken,
    int? expiresIn,
    String? refreshToken,
    NetCoreUser? user,
    String? errorMessage,
  }) {
    return LoginResponse(
      success: success ?? this.success,
      tokenType: tokenType ?? this.tokenType,
      accessToken: accessToken ?? this.accessToken,
      expiresIn: expiresIn ?? this.expiresIn,
      refreshToken: refreshToken ?? this.refreshToken,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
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
      errorMessage: errorMessage,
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
      errorMessage: entity.errorMessage,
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
          errorMessage == other.errorMessage;

  @override
  int get hashCode => Object.hash(success, tokenType, accessToken, expiresIn, refreshToken, user, errorMessage);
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
