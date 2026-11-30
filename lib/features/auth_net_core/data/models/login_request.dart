/// Request payload for `POST /login` (ASP.NET Core `MapIdentityApi`).
class LoginRequest {
  final String email;
  final String password;

  const LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() => <String, dynamic>{'email': email.trim(), 'password': password};
}
