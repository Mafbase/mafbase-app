import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:seating_generator_web/core/storage/token_storage.dart';

class TokenStorageImpl implements TokenStorage {
  final _storage = const FlutterSecureStorage();
  static const _authTokenKey = 'auth_token_key';
  static const _refreshTokenKey = 'refresh_token_key';
  static const _sessionKey = 'session_key';
  static const _legacyRecoveryTokenKey = 'recovery_token_key';

  @override
  Future<String?> get authToken => _storage.read(key: _authTokenKey);

  @override
  Future<String?> get refreshToken => _storage.read(key: _refreshTokenKey);

  @override
  Future<bool> get hasSession => _storage.containsKey(key: _sessionKey);

  @override
  Future<void> save({required String authToken, String? refreshToken, required bool hasSession}) async {
    await _storage.write(key: _refreshTokenKey, value: refreshToken);
    await _storage.write(key: _authTokenKey, value: authToken);
    await _storage.write(key: _sessionKey, value: hasSession ? 'true' : null);
    await _storage.delete(key: _legacyRecoveryTokenKey);
  }

  @override
  Future<void> clear() => Future.wait([
        for (final key in [_sessionKey, _refreshTokenKey, _authTokenKey, _legacyRecoveryTokenKey])
          _storage.delete(key: key),
      ]);
}
