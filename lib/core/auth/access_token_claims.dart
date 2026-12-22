import 'dart:convert';

class AccessTokenClaims {
  final DateTime? expiresAt;
  final String? email;

  const AccessTokenClaims({this.expiresAt, this.email});

  static AccessTokenClaims? tryParse(String token) {
    try {
      final payload = utf8.decode(base64Url.decode(base64Url.normalize(token.split('.')[1])));
      final claims = jsonDecode(payload) as Map<String, dynamic>;
      final exp = claims['exp'] as num?;

      return AccessTokenClaims(
        expiresAt: exp == null ? null : DateTime.fromMillisecondsSinceEpoch(exp.toInt() * 1000),
        email: claims['username'] as String?,
      );
    } catch (_) {
      return null;
    }
  }
}
