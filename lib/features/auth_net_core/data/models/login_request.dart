import '../../domain/entities/login_request_entity.dart';

/// Request payload for `POST /login` (ASP.NET Core `MapIdentityApi`).
class LoginRequest {
  final String email;
  final String password;

  const LoginRequest({required this.email, required this.password});

  factory LoginRequest.fromJson(Map<String, dynamic> json) {
    return LoginRequest(email: json['email'] as String, password: json['password'] as String);
  }

  Map<String, dynamic> toJson() => <String, dynamic>{'email': email.trim(), 'password': password};

  LoginRequest copyWith({String? email, String? password}) {
    return LoginRequest(email: email ?? this.email, password: password ?? this.password);
  }

  LoginRequestEntity toEntity() {
    return LoginRequestEntity(email: email, password: password);
  }

  factory LoginRequest.fromEntity(LoginRequestEntity entity) {
    return LoginRequest(email: entity.email, password: entity.password);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginRequest && runtimeType == other.runtimeType && email == other.email && password == other.password;

  @override
  int get hashCode => Object.hash(email, password);
}
