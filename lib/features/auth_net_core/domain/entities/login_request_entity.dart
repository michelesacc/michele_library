/// Request payload for `POST /login` (ASP.NET Core `MapIdentityApi`).
class LoginRequestEntity {
  final String email;
  final String password;

  const LoginRequestEntity({required this.email, required this.password});

  LoginRequestEntity copyWith({String? email, String? password}) {
    return LoginRequestEntity(email: email ?? this.email, password: password ?? this.password);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginRequestEntity &&
          runtimeType == other.runtimeType &&
          email == other.email &&
          password == other.password;

  @override
  int get hashCode => Object.hash(email, password);
}
