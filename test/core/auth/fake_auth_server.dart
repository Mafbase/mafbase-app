import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:protobuf/protobuf.dart';
import 'package:seating_generator_web/core/network/http_client.dart';
import 'package:seating_generator_web/core/storage/credential_secure_storage_impl.dart';
import 'package:seating_generator_web/core/storage/token_storage.dart';
import 'package:seating_generator_web/core/storage/token_storage_impl.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

const authTokenKey = 'auth_token_key';
const refreshTokenKey = 'refresh_token_key';
const sessionKey = 'session_key';
const recoveryTokenKey = 'recovery_token_key';
const loginKey = 'credential_login_key';
const passwordKey = 'credential_password_key';

typedef Handler = FutureOr<ResponseBody> Function(ServerRequest request);

class ServerRequest {
  final RequestOptions options;
  final Uint8List body;

  ServerRequest(this.options, this.body);

  String? get token => (options.headers['authorization'] as String?)?.replaceFirst('Bearer ', '');
}

/// Сервер на адаптере Dio: принимает только JWT из [validTokens], остальным отвечает 401.
class FakeAuthServer implements HttpClientAdapter {
  final requests = <ServerRequest>[];
  final validTokens = <String>{};
  final handlers = <String, Handler>{};

  List<ServerRequest> to(String path) => requests.where((r) => r.options.path == path).toList();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final body = await requestStream?.expand((chunk) => chunk).toList() ?? const <int>[];
    final request = ServerRequest(options, Uint8List.fromList(body));
    requests.add(request);
    return (handlers[options.path] ?? authorized)(request);
  }

  ResponseBody authorized(ServerRequest request) => validTokens.contains(request.token) ? ok() : status(401);

  @override
  void close({bool force = false}) {}
}

ResponseBody ok([GeneratedMessage? message]) => ResponseBody.fromBytes(message?.writeToBuffer() ?? const [], 200);

ResponseBody status(int code) => ResponseBody.fromBytes(ErrorOut(message: 'error $code').writeToBuffer(), code);

Never offline(ServerRequest request) =>
    throw DioException.connectionTimeout(timeout: const Duration(seconds: 10), requestOptions: request.options);

String jwt(DateTime expiresAt, {String id = '1'}) {
  String encode(Object value) => base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  final payload = {'exp': expiresAt.millisecondsSinceEpoch ~/ 1000, 'username': 'user@mail.ru', 'jti': id};
  return '${encode({'alg': 'HS256'})}.${encode(payload)}.signature';
}

Future<Map<String, String>> stored() => const FlutterSecureStorage().readAll();

MyHttpClient launchApp(
  FakeAuthServer server, {
  ClientType clientType = ClientType.mobileClient,
  TokenStorage? tokenStorage,
  void Function()? onSessionExpired,
  DateTime Function() now = DateTime.now,
}) =>
    MyHttpClient(
      'https://example.com',
      tokenStorage ?? TokenStorageImpl(),
      CredentialSecureStorageImpl(),
      clientType: clientType,
      adapter: server,
      onSessionExpired: onSessionExpired,
      now: now,
    );
