import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:protobuf/protobuf.dart';
import 'package:seating_generator_web/app/api_host.dart';
import 'package:seating_generator_web/core/auth/auth_session.dart';
import 'package:seating_generator_web/core/network/base_request.dart';
import 'package:seating_generator_web/core/network/connection_retry_interceptor.dart';
import 'package:seating_generator_web/core/storage/credential_storage.dart';
import 'package:seating_generator_web/core/storage/token_storage.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

class MyHttpClient {
  final String baseUrl;
  final TokenStorage _storage;
  late final AuthSession session;

  late final _client = Dio(
    BaseOptions(
      responseType: ResponseType.bytes,
      baseUrl: baseUrl,
      validateStatus: (status) {
        return status != null && status <= 500;
      },
      headers: {
        'Content-Type': 'application/protobuf',
        'Accept': 'application/protobuf',
      },
    ),
  )..interceptors.addAll([
      LogInterceptor(requestHeader: false),
      ConnectionRetryInterceptor(_fetch),
    ]);

  MyHttpClient(
    this.baseUrl,
    this._storage,
    CredentialStorage credentialStorage, {
    void Function()? onSessionExpired,
    ClientType clientType = kIsWeb ? ClientType.webClient : ClientType.mobileClient,
    HttpClientAdapter? adapter,
    DateTime Function() now = DateTime.now,
  }) {
    session = AuthSession(
      this,
      _storage,
      credentialStorage,
      clientType: clientType,
      onExpired: onSessionExpired,
      now: now,
    );
    if (adapter != null) _client.httpClientAdapter = adapter;
  }

  MyHttpClient.withDefaultUrl(
    TokenStorage storage,
    CredentialStorage credentialStorage, {
    void Function()? onSessionExpired,
  }) : this('https://$apiHost', storage, credentialStorage, onSessionExpired: onSessionExpired);

  MyHttpClient.autoForWeb(
    TokenStorage storage,
    CredentialStorage credentialStorage, {
    void Function()? onSessionExpired,
  }) : this(
          '${Uri.base.scheme}://${Uri.base.host}:${Uri.base.port}',
          storage,
          credentialStorage,
          onSessionExpired: onSessionExpired,
        );

  Future<Response> _fetch(RequestOptions options) => _client.fetch(options);

  Future<Response<T>> get<T>(String method, {bool resendOnUnauth = true}) =>
      _send('GET', method, resendOnUnauth: resendOnUnauth);

  Future<Response> post(String method, dynamic data, int contentLength, {bool resendOnUnauth = true}) =>
      _sendBody('POST', method, data, contentLength, resendOnUnauth);

  Future<Response> put(String method, dynamic data, int contentLength, {bool resendOnUnauth = true}) =>
      _sendBody('PUT', method, data, contentLength, resendOnUnauth);

  Future<Response<T>> delete<T>(String method, dynamic data, int contentLength, {bool resendOnUnauth = true}) =>
      _sendBody('DELETE', method, data, contentLength, resendOnUnauth);

  Future<Response> putFile(String method, List<int> bytes, [String? fileName]) => _send(
        'POST',
        method,
        // FormData одноразовая, повтору после 401 нужна новая.
        body: () => FormData.fromMap({
          'file': MultipartFile.fromBytes(bytes, filename: fileName ?? 'temp.csv'),
        }),
        headers: {HttpHeaders.contentTypeHeader: 'multipart/*'},
      );

  /// Публичный GET без авторизации.
  ///
  /// В отличие от [get], НЕ обновляет JWT по 401 и НЕ
  /// бросает исключение на 4xx — возвращает сырой [Response], чтобы вызывающий
  /// код мог сам разнести статус-коды (например, 403 vs 404). Используется для
  /// эндпоинтов, авторизуемых одноразовым ключом из диплинка.
  Future<Response> getPublic(String method) {
    return _client.get(
      method,
      options: Options(
        // Любой статус считаем «успешным» с точки зрения Dio — обработку 4xx/5xx
        // отдаём вызывающему коду.
        validateStatus: (_) => true,
        headers: const {},
      ),
    );
  }

  /// POST без JWT: ответ 401 сразу становится ошибкой, сессия не обновляется.
  Future<Response> postPublic(
    String method,
    Uint8List data, {
    CancelToken? cancelToken,
    Duration? timeout,
    bool repeatable = false,
  }) async {
    final response = await _client.post(
      method,
      data: data,
      cancelToken: cancelToken,
      options: Options(
        connectTimeout: timeout,
        receiveTimeout: timeout,
        extra: {ConnectionRetryInterceptor.repeatableKey: repeatable},
      ),
    );
    _checkResponse(response);

    return response;
  }

  Future<Response<T>> _sendBody<T>(
    String httpMethod,
    String method,
    dynamic data,
    int contentLength,
    bool resendOnUnauth,
  ) =>
      _send(
        httpMethod,
        method,
        body: () => data,
        headers: {HttpHeaders.contentLengthHeader: contentLength},
        resendOnUnauth: resendOnUnauth,
      );

  Future<Response<T>> _send<T>(
    String httpMethod,
    String method, {
    Object? Function()? body,
    Map<String, Object> headers = const {},
    bool resendOnUnauth = true,
  }) async {
    Future<Response<T>> attempt(String? token) => _client.request<T>(
          method,
          data: body?.call(),
          options: Options(
            method: httpMethod,
            headers: {
              ...headers,
              if (token != null && token.isNotEmpty) HttpHeaders.authorizationHeader: 'Bearer $token',
            },
          ),
        );

    final token = resendOnUnauth ? await session.accessToken() : await _storage.authToken;
    var response = await attempt(token);

    if (response.statusCode == HttpStatus.unauthorized && resendOnUnauth) {
      final renewedToken = await session.renew(token);
      if (renewedToken != null) response = await attempt(renewedToken);
    }
    _checkResponse(response);

    return response;
  }

  void _checkResponse(Response response) {
    if (response.statusCode == HttpStatus.unauthorized) {
      throw UnauthenticatedError();
    }

    if ((response.statusCode ?? 500) >= 400) {
      throw RequestError(
        ErrorOut.fromBuffer(parseResponseData(response.data)).message,
      );
    }

    if (response.statusCode == HttpStatus.forbidden) {
      throw ForbiddenError(
        ErrorOut.fromBuffer(parseResponseData(response.data)).message,
      );
    }
  }
}

extension GeneratedExt on GeneratedMessage {
  String toByteString() {
    final bytes = Uint8List.fromList(writeToBuffer());

    return utf8.decode(bytes, allowMalformed: true);
  }
}

class RequestError extends Error {
  final String? message;

  RequestError([this.message]);

  @override
  String toString() {
    if (message == null) {
      return 'RequestError';
    } else {
      return 'RequestError: $message';
    }
  }
}

class UnauthenticatedError extends Error {
  final String? message;

  UnauthenticatedError([this.message]);

  @override
  String toString() {
    if (message == null) {
      return 'UnauthenticatedError';
    } else {
      return 'UnauthenticatedError: $message';
    }
  }
}

class ForbiddenError extends Error {
  final String? message;

  ForbiddenError([this.message]);

  @override
  String toString() {
    return "UnauthenticatedError${message == null ? "" : ": $message"}";
  }
}
