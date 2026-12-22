abstract class TokenStorage {
  Future<String?> get authToken;

  /// На вебе всегда `null`: refresh-токен лежит в HttpOnly cookie.
  Future<String?> get refreshToken;

  /// Можно ли обновить JWT. На вебе это единственный признак входа, cookie из Dart не видна.
  Future<bool> get hasSession;

  Future<void> save({required String authToken, String? refreshToken, required bool hasSession});

  Future<void> clear();
}
