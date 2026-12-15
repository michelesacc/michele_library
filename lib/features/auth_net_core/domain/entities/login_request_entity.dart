/// Request payload for `POST /login` (ASP.NET Core `MapIdentityApi`).
class LoginRequestEntity {
  final String email;
  final String password;

  const LoginRequestEntity({required this.email, required this.password});
}
