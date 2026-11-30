/// Response payload from `GET /api/authAI/mobile-access`.
class MobileAccessResponse {
  final String? userId;
  final String? email;
  final String? userName;
  final bool emailConfirmed;
  final bool isLockedOut;
  final List<String> roles;
  final bool canUseApp;
  final bool canUseServer;

  const MobileAccessResponse({
    required this.userId,
    required this.email,
    required this.userName,
    required this.emailConfirmed,
    required this.isLockedOut,
    required this.roles,
    required this.canUseApp,
    required this.canUseServer,
  });

  factory MobileAccessResponse.fromJson(Map<String, dynamic> json) {
    final rawRoles = json['roles'] ?? json['Roles'];
    final roles = rawRoles is List ? rawRoles.map((role) => role.toString()).toList(growable: false) : const <String>[];

    return MobileAccessResponse(
      userId: (json['userId'] ?? json['UserId'])?.toString(),
      email: (json['email'] ?? json['Email'])?.toString(),
      userName: (json['userName'] ?? json['UserName'])?.toString(),
      emailConfirmed: _readBool(json['emailConfirmed'] ?? json['EmailConfirmed']),
      isLockedOut: _readBool(json['isLockedOut'] ?? json['IsLockedOut']),
      roles: roles,
      canUseApp: _readBool(json['canUseApp'] ?? json['CanUseApp']),
      canUseServer: _readBool(json['canUseServer'] ?? json['CanUseServer']),
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'userId': userId,
    'email': email,
    'userName': userName,
    'emailConfirmed': emailConfirmed,
    'isLockedOut': isLockedOut,
    'roles': roles,
    'canUseApp': canUseApp,
    'canUseServer': canUseServer,
  };

  static bool _readBool(Object? value) => switch (value) {
    bool b => b,
    String s => s.toLowerCase() == 'true',
    _ => false,
  };
}
