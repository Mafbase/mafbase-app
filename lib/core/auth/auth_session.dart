import 'dart:async';

import 'package:dio/dio.dart';
import 'package:seating_generator_web/core/auth/access_token_claims.dart';
import 'package:seating_generator_web/core/auth/data/requests/login_request.dart';
import 'package:seating_generator_web/core/auth/data/requests/logout_request.dart';
import 'package:seating_generator_web/core/auth/data/requests/refresh_token_request.dart';
import 'package:seating_generator_web/core/network/http_client.dart';
import 'package:seating_generator_web/core/storage/credential_storage.dart';
import 'package:seating_generator_web/core/storage/token_storage.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

/// Сессия на этом устройстве: открывает её, обновляет JWT и завершает при выходе.
class AuthSession {
  AuthSession(
    this._client,
    this._tokenStorage,
    this._credentialStorage, {
    required this.clientType,
    void Function()? onExpired,
    DateTime Function() now = DateTime.now,
  })  : _onExpired = onExpired,
        _now = now;

  static const _renewBeforeExpiry = Duration(minutes: 1);

  /// Если часы на устройстве спешат, любой новый JWT выглядит просроченным.
  static const _minRenewalInterval = Duration(minutes: 5);

  static const _legacyLoginTimeout = Duration(seconds: 10);

  final MyHttpClient _client;
  final TokenStorage _tokenStorage;
  final CredentialStorage _credentialStorage;
  final ClientType clientType;
  final void Function()? _onExpired;
  final DateTime Function() _now;

  late final Future<void> _legacyMigration = _migrateLegacyPassword();

  Future<String?>? _renewal;
  CancelToken? _renewalCancelToken;
  DateTime? _renewedAt;
  Future<void> _storageQueue = Future.value();
  Future<void>? _revocation;

  Future<String?> get email async {
    final token = await _tokenStorage.authToken;
    return token == null ? null : AccessTokenClaims.tryParse(token)?.email;
  }

  /// JWT для запроса; истекающий меняет заранее. Сбой обновления не ошибка: запрос уйдёт с прежним токеном.
  Future<String?> accessToken() async {
    await _legacyMigration;

    final token = await _tokenStorage.authToken;
    if (_renewal == null && (!_expiresSoon(token) || !await _tokenStorage.hasSession)) return token;

    await _renewOnce().then((_) {}, onError: (_) {});
    return _tokenStorage.authToken;
  }

  /// JWT взамен отклонённого сервером, `null` — сессии нет или она закончилась.
  Future<String?> renew(String? rejectedToken) async {
    if (_renewal == null) {
      final token = await _tokenStorage.authToken;
      if (token != null && token != rejectedToken) return token;
    }
    return _renewOnce();
  }

  Future<LoginEventOut> login(String email, String password) async {
    // Ответ на выход стирает cookie: придя позже ответа на вход, он стёр бы новую сессию.
    await _revocation;

    final out = await LoginRequest(
      LoginEvent(email: email, password: password, clientType: clientType),
    ).execute(_client);
    if (out.error == LoginEventOut_Error.noError && out.token.isNotEmpty) {
      await start(out.token, out.hasRefreshToken() ? out.refreshToken : null);
    }
    return out;
  }

  Future<void> start(String token, String? refreshToken) {
    _abandonRenewal();
    return _enqueue(() async {
      await _credentialStorage.cleanup();
      await _save(token, refreshToken);
    });
  }

  /// Сразу забывает сессию на устройстве, сервер отзывает её в фоне.
  Future<void> end() async {
    _abandonRenewal();
    final refreshToken = await _enqueue(() async {
      final refreshToken = await _tokenStorage.refreshToken.onError((_, __) => null);
      await _forget();
      return refreshToken;
    });
    _revocation = LogoutRequest(LogoutEvent(refreshToken: refreshToken)).execute(_client).onError((_, __) {});
  }

  bool _expiresSoon(String? token) {
    if (token == null) return true;

    final now = _now();
    final renewedAt = _renewedAt;
    if (renewedAt != null && now.difference(renewedAt) < _minRenewalInterval) return false;

    final expiresAt = AccessTokenClaims.tryParse(token)?.expiresAt;
    return expiresAt != null && expiresAt.difference(now) < _renewBeforeExpiry;
  }

  Future<void> _migrateLegacyPassword() async {
    try {
      if (await _tokenStorage.hasSession) {
        await _credentialStorage.cleanup();
      } else if (await _credentialStorage.read() != null) {
        await _renewOnce();
      }
    } catch (_) {
      // Пароль остался в хранилище: следующая попытка — при 401 или следующем запуске.
    }
  }

  Future<String?> _renewOnce() {
    final current = _renewal;
    if (current != null) return current;

    final cancelToken = _renewalCancelToken = CancelToken();
    return _renewal = _renew(cancelToken).whenComplete(() {
      if (identical(_renewalCancelToken, cancelToken)) _renewal = null;
    });
  }

  Future<String?> _renew(CancelToken cancelToken) async {
    try {
      if (await _tokenStorage.hasSession) return await _refresh(cancelToken);

      final credentials = await _credentialStorage.read();
      if (credentials != null) return await _loginWithLegacyPassword(credentials, cancelToken);

      if (await _tokenStorage.authToken != null) await _expire(cancelToken);
      return null;
    } on DioException {
      if (cancelToken.isCancelled) return null;
      rethrow;
    }
  }

  Future<String?> _refresh(CancelToken cancelToken) async {
    final RefreshTokenEventOut out;
    try {
      out = await RefreshTokenRequest(
        RefreshTokenEvent(refreshToken: await _tokenStorage.refreshToken),
      ).execute(_client, cancelToken: cancelToken);
    } on UnauthenticatedError {
      await _expire(cancelToken);
      return null;
    }
    if (out.token.isEmpty) throw RequestError();

    return _enqueue(() async {
      // Сессию могли завершить и в другой вкладке, тогда отменять запрос было некому.
      if (cancelToken.isCancelled || !await _tokenStorage.hasSession) return null;
      await _save(out.token, out.hasRefreshToken() ? out.refreshToken : null);
      return out.token;
    });
  }

  Future<String?> _loginWithLegacyPassword(Credentials credentials, CancelToken cancelToken) async {
    final out = await LoginRequest(
      LoginEvent(email: credentials.login, password: credentials.password, clientType: clientType),
      timeout: _legacyLoginTimeout,
    ).execute(_client, cancelToken: cancelToken);
    if (out.error != LoginEventOut_Error.noError) {
      await _expire(cancelToken);
      return null;
    }
    if (out.token.isEmpty) throw RequestError();

    return _enqueue(() async {
      if (cancelToken.isCancelled) return null;
      final hasSession = await _save(out.token, out.hasRefreshToken() ? out.refreshToken : null);
      if (hasSession) await _credentialStorage.cleanup();
      return out.token;
    });
  }

  void _abandonRenewal() {
    _renewalCancelToken?.cancel();
    _renewalCancelToken = null;
    _renewal = null;
  }

  Future<bool> _save(String token, String? refreshToken) async {
    final hasSession = clientType == ClientType.webClient || refreshToken != null;
    await _tokenStorage.save(authToken: token, refreshToken: refreshToken, hasSession: hasSession);
    _renewedAt = _now();
    return hasSession;
  }

  Future<void> _expire(CancelToken cancelToken) => _enqueue(() async {
        if (cancelToken.isCancelled) return;
        await _forget();
        _onExpired?.call();
      });

  Future<void> _forget() => Future.wait([_tokenStorage.clear(), _credentialStorage.cleanup()]);

  /// Записи в хранилище идут по очереди, чтобы выход не смешался с сохранением новых токенов.
  Future<T> _enqueue<T>(Future<T> Function() action) {
    final result = _storageQueue.then((_) => action());
    _storageQueue = result.then((_) {}, onError: (_) {});
    return result;
  }
}
