@Timeout(Duration(seconds: 10))
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seating_generator_web/core/auth/auth_notifier.dart';
import 'package:seating_generator_web/core/auth/auth_notifier_model.dart';
import 'package:seating_generator_web/core/auth/data/auth_repository_impl.dart';
import 'package:seating_generator_web/core/auth/domain/interactors/logout_interactor.dart';
import 'package:seating_generator_web/core/auth/domain/models/login_model.dart';
import 'package:seating_generator_web/core/auth/domain/models/sign_up_model.dart';
import 'package:seating_generator_web/core/network/http_client.dart';
import 'package:seating_generator_web/core/storage/credential_storage.dart';
import 'package:seating_generator_web/core/storage/token_storage_impl.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

import 'fake_auth_server.dart';

const _path = '/api/data';
const _refresh = '/api/refreshToken';
const _login = '/api/login';
const _logout = '/api/logout';

/// Даёт остановить запись токенов на середине.
class _SlowTokenStorage extends TokenStorageImpl {
  final saving = Completer<void>();
  final resume = Completer<void>();

  @override
  Future<void> save({required String authToken, String? refreshToken, required bool hasSession}) async {
    saving.complete();
    await resume.future;
    await super.save(authToken: authToken, refreshToken: refreshToken, hasSession: hasSession);
  }
}

void main() {
  final realNow = DateTime.now();
  final fresh = jwt(realNow.add(const Duration(minutes: 15)), id: 'fresh');
  final revoked = jwt(realNow.add(const Duration(minutes: 10)), id: 'revoked');
  final expiring = jwt(realNow.add(const Duration(seconds: 30)), id: 'expiring');
  final expired = jwt(realNow.subtract(const Duration(minutes: 5)), id: 'expired');

  late FakeAuthServer server;
  late int expirations;

  void store(Map<String, String> values) => FlutterSecureStorage.setMockInitialValues(Map.of(values));

  void storeSession(String token, {String? refreshToken = 'refresh-1'}) => store({
        authTokenKey: token,
        if (refreshToken != null) refreshTokenKey: refreshToken,
        sessionKey: 'true',
      });

  void storeLegacy({String? token}) => store({
        if (token != null) authTokenKey: token,
        recoveryTokenKey: 'recovery',
        loginKey: 'user@mail.ru',
        passwordKey: 'secret-password',
      });

  MyHttpClient launch({
    ClientType clientType = ClientType.mobileClient,
    TokenStorageImpl? tokenStorage,
    DateTime Function() now = DateTime.now,
  }) =>
      launchApp(
        server,
        clientType: clientType,
        tokenStorage: tokenStorage,
        onSessionExpired: () => expirations++,
        now: now,
      );

  setUp(() {
    store({});
    expirations = 0;
    server = FakeAuthServer()
      ..validTokens.add(fresh)
      ..handlers[_refresh] = ((_) => ok(RefreshTokenEventOut(token: fresh, refreshToken: 'refresh-2')))
      ..handlers[_logout] = ((_) => ok());
  });

  group('обновление после 401', () {
    test('обновляет JWT и повторяет запрос с тем же телом', () async {
      storeSession(revoked);

      await launch().post(_path, Stream.fromIterable([utf8.encode('body')]), 4);

      expect(server.to(_path).map((r) => r.token), [revoked, fresh]);
      expect(server.to(_path).map((r) => utf8.decode(r.body)), ['body', 'body']);
      expect(RefreshTokenEvent.fromBuffer(server.to(_refresh).single.body).refreshToken, 'refresh-1');
      expect(await stored(), {authTokenKey: fresh, refreshTokenKey: 'refresh-2', sessionKey: 'true'});
    });

    test('параллельные 401 ждут одного обновления', () async {
      storeSession(revoked);
      final client = launch();

      await Future.wait([for (var i = 0; i < 5; i++) client.get<dynamic>(_path)]);

      expect(server.to(_refresh), hasLength(1));
      expect(server.to(_path).where((r) => r.token == fresh), hasLength(5));
    });

    test('ожидающие запросы продолжаются после сохранения нового refresh-токена', () async {
      storeSession(revoked);
      final seen = <String?>[];
      server.handlers[_path] = (request) async {
        if (request.token == fresh) seen.add((await stored())[refreshTokenKey]);
        return server.authorized(request);
      };
      final client = launch();

      await Future.wait([client.get<dynamic>(_path), client.get<dynamic>(_path)]);

      expect(seen, ['refresh-2', 'refresh-2']);
    });

    test('поздний 401 на старый JWT повторяется с новым без второго обновления', () async {
      storeSession(revoked);
      final slow = Completer<ResponseBody>();
      server.handlers['/api/slow'] =
          (request) async => request.token == revoked ? await slow.future : server.authorized(request);
      final client = launch();

      final slowRequest = client.get<dynamic>('/api/slow');
      await client.get<dynamic>(_path);
      slow.complete(status(401));
      await slowRequest;

      expect(server.to(_refresh), hasLength(1));
      expect(server.to('/api/slow').map((r) => r.token), [revoked, fresh]);
    });

    test('повторный 401 не зацикливает и не завершает сессию', () async {
      storeSession(revoked);
      server.handlers[_path] = (_) => status(401);

      await expectLater(launch().get<dynamic>(_path), throwsA(isA<UnauthenticatedError>()));

      expect(server.to(_path), hasLength(2));
      expect(server.to(_refresh), hasLength(1));
      expect(await stored(), containsPair(refreshTokenKey, 'refresh-2'));
      expect(expirations, 0);
    });

    test('401 от refreshToken завершает сессию', () async {
      storeSession(revoked);
      server.handlers[_refresh] = (_) => status(401);
      final client = launch();

      await Future.wait([
        for (var i = 0; i < 3; i++) expectLater(client.get<dynamic>(_path), throwsA(isA<UnauthenticatedError>())),
      ]);

      expect(server.to(_refresh), hasLength(1));
      expect(await stored(), isEmpty);
      expect(expirations, 1);
    });

    for (final (name, handler, error) in <(String, Handler, Matcher)>[
      ('ошибка сети', offline, isA<DioException>()),
      ('ответ 500', (_) => status(500), isA<RequestError>()),
      ('ответ 503', (_) => status(503), isA<DioException>()),
      ('пустой ответ 200', (_) => ok(), isA<RequestError>()),
    ]) {
      test('$name при обновлении не трогает сессию', () async {
        storeSession(revoked);
        server.handlers[_refresh] = handler;
        final client = launch();

        await expectLater(client.get<dynamic>(_path), throwsA(error));
        expect(await stored(), {authTokenKey: revoked, refreshTokenKey: 'refresh-1', sessionKey: 'true'});
        expect(expirations, 0);

        server.handlers[_refresh] = (_) => ok(RefreshTokenEventOut(token: fresh, refreshToken: 'refresh-2'));
        await client.get<dynamic>(_path);
        expect(await stored(), containsPair(refreshTokenKey, 'refresh-2'));
      });
    }

    test('обрыв соединения при обновлении повторяется', () async {
      storeSession(revoked);
      server.handlers[_refresh] = (_) => server.to(_refresh).length == 1
          ? throw const SocketException('Connection reset by peer')
          : ok(RefreshTokenEventOut(token: fresh, refreshToken: 'refresh-2'));

      await launch().get<dynamic>(_path);

      expect(server.to(_refresh), hasLength(2));
      expect(await stored(), containsPair(refreshTokenKey, 'refresh-2'));
    });

    test('загрузка файла повторяется с новым JWT и тем же файлом', () async {
      storeSession(revoked);

      await launch().putFile('/api/upload', utf8.encode('file-content'), 'photo.png');

      final uploads = server.to('/api/upload');
      expect(uploads.map((r) => r.token), [revoked, fresh]);
      for (final upload in uploads) {
        expect(utf8.decode(upload.body), allOf(contains('file-content'), contains('photo.png')));
        expect(upload.options.headers['content-type'], startsWith('multipart/form-data; boundary='));
      }
    });

    test('resendOnUnauth: false не обновляет сессию', () async {
      storeSession(expired);

      await expectLater(launch().get<dynamic>(_path, resendOnUnauth: false), throwsA(isA<UnauthenticatedError>()));

      expect(server.requests, hasLength(1));
      expect(await stored(), containsPair(refreshTokenKey, 'refresh-1'));
    });
  });

  group('обновление заранее', () {
    test('истекающий JWT меняется до запроса, один раз на все запросы', () async {
      storeSession(expiring);
      server.validTokens.add(expiring);
      final client = launch();

      await Future.wait([for (var i = 0; i < 3; i++) client.get<dynamic>(_path)]);

      expect(server.requests.first.options.path, _refresh);
      expect(server.to(_refresh), hasLength(1));
      expect(server.to(_path).map((r) => r.token), [fresh, fresh, fresh]);
    });

    test('при ошибке сети запрос уходит с ещё действующим JWT', () async {
      storeSession(expiring);
      server.validTokens.add(expiring);
      server.handlers[_refresh] = offline;

      await launch().get<dynamic>(_path);

      expect(server.to(_path).single.token, expiring);
      expect(await stored(), containsPair(refreshTokenKey, 'refresh-1'));
    });

    test('спешащие часы не вызывают обновление на каждом запросе', () async {
      storeSession(fresh);
      var now = realNow.add(const Duration(hours: 1));
      final client = launch(now: () => now);

      for (var i = 0; i < 4; i++) {
        await client.get<dynamic>(_path);
        now = now.add(const Duration(minutes: 1));
      }
      expect(server.to(_refresh), hasLength(1));
    });

    test('при отстающих часах JWT обновляется по 401', () async {
      storeSession(expired);

      await launch(now: () => realNow.subtract(const Duration(hours: 1))).get<dynamic>(_path);

      expect(server.to(_path).map((r) => r.token), [expired, fresh]);
      expect(server.to(_refresh), hasLength(1));
    });
  });

  group('без входа', () {
    for (final clientType in [ClientType.webClient, ClientType.mobileClient]) {
      test('401 не вызывает обновление, $clientType', () async {
        await expectLater(
          launch(clientType: clientType).get<dynamic>(_path),
          throwsA(isA<UnauthenticatedError>()),
        );

        expect(server.requests.single.options.path, _path);
        expect(server.requests.single.token, isNull);
      });
    }

    test('старый JWT без пароля и refresh-токена забывается после 401', () async {
      store({authTokenKey: expired, recoveryTokenKey: 'recovery'});

      await expectLater(launch().get<dynamic>(_path), throwsA(isA<UnauthenticatedError>()));

      expect(server.requests, hasLength(1));
      expect(await stored(), isEmpty);
      expect(expirations, 1);
    });
  });

  group('перенос со старой версии', () {
    void answerLogin(LoginEventOut out) => server.handlers[_login] = (_) => ok(out);

    test('входит по сохранённому паролю один раз и стирает его', () async {
      storeLegacy(token: revoked);
      answerLogin(LoginEventOut(token: fresh, refreshToken: 'refresh-1', id: 7));
      final client = launch();

      await Future.wait([for (var i = 0; i < 3; i++) client.get<dynamic>(_path)]);

      final event = LoginEvent.fromBuffer(server.to(_login).single.body);
      expect((event.email, event.password), ('user@mail.ru', 'secret-password'));
      expect(event.clientType, ClientType.mobileClient);
      expect(server.to(_path).map((r) => r.token), [fresh, fresh, fresh]);
      expect(await stored(), {authTokenKey: fresh, refreshTokenKey: 'refresh-1', sessionKey: 'true'});
    });

    test('на вебе запоминает только признак сессии', () async {
      storeLegacy(token: revoked);
      answerLogin(LoginEventOut(token: fresh, id: 7));

      await launch(clientType: ClientType.webClient).get<dynamic>(_path);

      expect(LoginEvent.fromBuffer(server.to(_login).single.body).clientType, ClientType.webClient);
      expect(await stored(), {authTokenKey: fresh, sessionKey: 'true'});
    });

    test('неверный пароль стирается, сессия завершается', () async {
      storeLegacy(token: revoked);
      answerLogin(LoginEventOut(error: LoginEventOut_Error.invalidCredentials));

      await expectLater(launch().get<dynamic>(_path), throwsA(isA<UnauthenticatedError>()));

      expect(server.to(_login), hasLength(1));
      expect(await stored(), isEmpty);
      expect(expirations, 1);
    });

    test('без сети пароль остаётся до следующего запуска, старый JWT работает', () async {
      storeLegacy(token: revoked);
      server.validTokens.add(revoked);
      server.handlers[_login] = offline;
      final before = await stored();
      final client = launch();

      await client.get<dynamic>(_path);
      await client.get<dynamic>(_path);

      expect(server.to(_login), hasLength(1));
      expect(await stored(), before);
      expect(expirations, 0);

      answerLogin(LoginEventOut(token: fresh, refreshToken: 'refresh-1', id: 7));
      await launch().get<dynamic>(_path);

      expect(server.to(_path).last.token, fresh);
      expect(await stored(), isNot(contains(passwordKey)));
    });

    test('без сети публичные запросы не ждут новых попыток входа', () async {
      storeLegacy();
      server.handlers[_login] = offline;
      server.handlers[_path] = (_) => ok();
      final client = launch();

      await client.get<dynamic>(_path);
      await client.get<dynamic>(_path);

      expect(server.to(_login), hasLength(1));
    });

    test('без сети и с просроченным JWT запрос получает ошибку сети', () async {
      storeLegacy(token: expired);
      server.handlers[_login] = offline;
      final before = await stored();

      await expectLater(launch().get<dynamic>(_path), throwsA(isA<DioException>()));

      expect(await stored(), before);
      expect(expirations, 0);
    });

    test('сервер без refresh-токенов: пароль не стирается', () async {
      storeLegacy();
      answerLogin(LoginEventOut(token: fresh, id: 7));

      await launch().get<dynamic>(_path);

      expect(server.to(_path).single.token, fresh);
      expect(await stored(), containsPair(passwordKey, 'secret-password'));
      expect(await stored(), isNot(contains(sessionKey)));
    });

    test('пароль, оставшийся рядом с открытой сессией, стирается без входа', () async {
      storeLegacy();
      await TokenStorageImpl().save(authToken: fresh, refreshToken: 'refresh-1', hasSession: true);

      await launch().get<dynamic>(_path);

      expect(server.to(_login), isEmpty);
      expect(await stored(), {authTokenKey: fresh, refreshTokenKey: 'refresh-1', sessionKey: 'true'});
    });
  });

  group('веб', () {
    test('обновляет JWT по cookie: тело запроса пустое, refresh-токен не хранится', () async {
      storeSession(revoked, refreshToken: null);
      server.handlers[_refresh] = (_) => ok(RefreshTokenEventOut(token: fresh));

      await launch(clientType: ClientType.webClient).get<dynamic>(_path);

      expect(server.to(_refresh).single.body, isEmpty);
      expect(await stored(), {authTokenKey: fresh, sessionKey: 'true'});
    });

    test('выход в другой вкладке во время обновления не отменяется', () async {
      storeSession(revoked, refreshToken: null);
      server.handlers[_refresh] = (_) async {
        await TokenStorageImpl().clear();
        return ok(RefreshTokenEventOut(token: fresh));
      };

      await expectLater(
        launch(clientType: ClientType.webClient).get<dynamic>(_path),
        throwsA(isA<UnauthenticatedError>()),
      );

      expect(await stored(), isEmpty);
    });

    test('после выхода без сети сессия не восстанавливается по cookie', () async {
      storeSession(fresh, refreshToken: null);
      server.handlers[_logout] = offline;
      server.handlers[_refresh] = (_) => ok(RefreshTokenEventOut(token: fresh));

      await launch(clientType: ClientType.webClient).session.end();
      await expectLater(
        launch(clientType: ClientType.webClient).get<dynamic>(_path),
        throwsA(isA<UnauthenticatedError>()),
      );

      expect(server.to(_refresh), isEmpty);
      expect(await stored(), isEmpty);
    });
  });

  group('выход', () {
    test('забывает сессию и отзывает её на сервере', () async {
      storeSession(fresh);
      final notifier = AuthNotifier()..value = const AuthNotifierModel.authorized(userId: 7);

      await LogoutInteractor(launch().session, notifier)();
      await pumpEventQueue();

      expect(LogoutEvent.fromBuffer(server.to(_logout).single.body).refreshToken, 'refresh-1');
      expect(await stored(), isEmpty);
      expect(notifier.value, const AuthNotifierModel.unauthorized());
    });

    test('не ждёт зависшую сеть и стирает пароль прежней версии', () async {
      storeLegacy(token: fresh);
      server.handlers[_logout] = (_) => Completer<ResponseBody>().future;

      await launch().session.end();

      expect(await stored(), isEmpty);
    });

    test('во время обновления не возвращает токены в хранилище', () async {
      storeSession(revoked);
      final refresh = Completer<ResponseBody>();
      server.handlers[_refresh] = (_) => refresh.future;
      final client = launch();

      final request = expectLater(client.get<dynamic>(_path), throwsA(isA<UnauthenticatedError>()));
      await pumpEventQueue();
      expect(server.to(_refresh), hasLength(1));
      await client.session.end();
      refresh.complete(ok(RefreshTokenEventOut(token: fresh, refreshToken: 'refresh-2')));
      await request;
      await pumpEventQueue();

      expect(await stored(), isEmpty);
      expect(expirations, 0);
    });

    test('во время переноса со старой версии не открывает новую сессию', () async {
      storeLegacy(token: revoked);
      final login = Completer<ResponseBody>();
      server.handlers[_login] = (_) => login.future;
      final client = launch();

      final request = expectLater(client.get<dynamic>(_path), throwsA(isA<UnauthenticatedError>()));
      await pumpEventQueue();
      expect(server.to(_login), hasLength(1));
      await client.session.end();
      login.complete(ok(LoginEventOut(token: fresh, refreshToken: 'refresh-1', id: 7)));
      await request;
      await pumpEventQueue();

      expect(await stored(), isEmpty);
    });

    for (final (name, answer) in [
      ('успешное обновление', ok(RefreshTokenEventOut(token: fresh, refreshToken: 'refresh-2'))),
      ('отказ в обновлении', status(401)),
    ]) {
      test('$name прежней сессии не задевает вход, сделанный после выхода', () async {
        storeSession(revoked);
        final refresh = Completer<ResponseBody>();
        server.handlers[_refresh] = (_) => refresh.future;
        server.handlers[_login] = (_) => ok(LoginEventOut(token: fresh, refreshToken: 'other-refresh', id: 8));
        final client = launch();

        unawaited(client.get<dynamic>(_path).then((_) {}, onError: (_) {}));
        await pumpEventQueue();
        expect(server.to(_refresh), hasLength(1));
        await client.session.end();
        await client.session.login('other@mail.ru', 'other-password');
        refresh.complete(answer);
        await pumpEventQueue();

        expect(await stored(), {authTokenKey: fresh, refreshTokenKey: 'other-refresh', sessionKey: 'true'});
        expect(expirations, 0);
      });
    }

    test('во время записи новых токенов стирает и их', () async {
      storeSession(revoked);
      final storage = _SlowTokenStorage();
      final client = launch(tokenStorage: storage);

      unawaited(client.get<dynamic>(_path).then((_) {}, onError: (_) {}));
      await storage.saving.future;
      final logout = client.session.end();
      storage.resume.complete();
      await logout;
      await pumpEventQueue();

      expect(await stored(), isEmpty);
    });

    test('новый вход ждёт ответа на выход, чтобы тот не стёр cookie новой сессии', () async {
      storeSession(fresh, refreshToken: null);
      final logout = Completer<ResponseBody>();
      server.handlers[_logout] = (_) => logout.future;
      server.handlers[_login] = (_) => ok(LoginEventOut(token: fresh, id: 7));
      final client = launch(clientType: ClientType.webClient);

      await client.session.end();
      final login = client.session.login('user@mail.ru', 'secret-password');
      await pumpEventQueue();
      expect(server.to(_login), isEmpty);

      logout.complete(ok());
      await login;
      expect(await stored(), {authTokenKey: fresh, sessionKey: 'true'});
    });
  });

  group('AuthRepository', () {
    test('вход сохраняет токены, но не пароль', () async {
      server.handlers[_login] = (_) => ok(LoginEventOut(token: fresh, refreshToken: 'refresh-1', id: 7));
      final client = launch();

      final result = await AuthRepositoryImpl(client).login('user@mail.ru', 'secret-password');

      expect(result, const LoginModel.success(userId: 7));
      expect(LoginEvent.fromBuffer(server.to(_login).single.body).clientType, ClientType.mobileClient);
      expect(await stored(), {authTokenKey: fresh, refreshTokenKey: 'refresh-1', sessionKey: 'true'});
      expect(await client.session.email, 'user@mail.ru');
    });

    test('неверный пароль не закрывает открытую сессию', () async {
      storeSession(fresh);
      server.handlers[_login] = (_) => ok(LoginEventOut(error: LoginEventOut_Error.invalidCredentials));

      final result = await AuthRepositoryImpl(launch()).login('user@mail.ru', 'wrong');

      expect(result, const LoginModel.error());
      expect(await stored(), containsPair(refreshTokenKey, 'refresh-1'));
    });

    test('регистрация с подтверждением почты ничего не сохраняет, вход после кода открывает сессию', () async {
      server.handlers['/api/signUp'] = (_) => ok(SignUpEventOut(error: SignUpEventOut_Error.needVerification, id: 7));
      server.handlers['/api/emailVerification'] =
          (_) => ok(EmailVerificationEventOut(status: EmailVerificationEventOut_Status.success));
      server.handlers[_login] = (_) => ok(LoginEventOut(token: fresh, refreshToken: 'refresh-1', id: 7));
      final repository = AuthRepositoryImpl(launch());

      final signUp = await repository.signUp('user@mail.ru', 'secret-password');
      expect(signUp, const SignUpModel(error: ErrorEnum.needVerification, id: 7));
      expect(SignUpEvent.fromBuffer(server.to('/api/signUp').single.body).clientType, ClientType.mobileClient);
      expect(await stored(), isEmpty);

      expect(await repository.verificate(7, '1234'), isTrue);
      expect(await stored(), isEmpty);

      await repository.login('user@mail.ru', 'secret-password');
      expect(await stored(), containsPair(refreshTokenKey, 'refresh-1'));
    });
  });

  group('логи', () {
    test('токены и пароль не печатаются', () async {
      storeSession(revoked);
      server.handlers[_login] = (_) => ok(LoginEventOut(token: fresh, refreshToken: 'refresh-3', id: 7));
      final output = StringBuffer();

      await runZoned(
        () async {
          final client = launch();
          await client.get<dynamic>(_path);
          await client.session.login('user@mail.ru', 'secret-password');
          await client.session.end();
          await pumpEventQueue();
        },
        zoneSpecification: ZoneSpecification(print: (_, __, ___, line) => output.writeln(line)),
      );

      expect(output.toString(), contains(_refresh));
      for (final secret in [revoked, fresh, 'refresh-1', 'refresh-2', 'refresh-3', 'secret-password']) {
        expect(output.toString(), isNot(contains(secret)));
        expect(output.toString(), isNot(contains(utf8.encode(secret).join(', '))));
      }
    });

    test('Credentials.toString не раскрывает пароль', () {
      expect(Credentials('user@mail.ru', 'secret-password').toString(), isNot(contains('secret-password')));
    });
  });
}
