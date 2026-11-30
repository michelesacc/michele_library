/// Response payload from `POST /login` and `POST /refresh`.
///
/// UnixContAI issues ASP.NET Core DataProtection opaque bearer tokens
/// (`expiresIn` is typically `900` seconds = 15 minutes; refresh token lasts
/// 30 days). Do not attempt to decode `accessToken` as a JWT.
class TokenResponse {
  final String tokenType;
  final String accessToken;
  final int expiresIn;
  final String refreshToken;

  const TokenResponse({
    required this.tokenType,
    required this.accessToken,
    required this.expiresIn,
    required this.refreshToken,
  });

  factory TokenResponse.fromJson(Map<String, dynamic> json) {
    final rawExpiresIn = json['expiresIn'] ?? json['ExpiresIn'];
    final expiresIn = switch (rawExpiresIn) {
      int value => value,
      num value => value.toInt(),
      String value => int.tryParse(value) ?? 0,
      _ => 0,
    };

    return TokenResponse(
      tokenType: (json['tokenType'] ?? json['TokenType'] ?? 'Bearer').toString(),
      accessToken: (json['accessToken'] ?? json['AccessToken'] ?? '').toString(),
      expiresIn: expiresIn,
      refreshToken: (json['refreshToken'] ?? json['RefreshToken'] ?? '').toString(),
    );
  }
}
