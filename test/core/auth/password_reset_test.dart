@Timeout(Duration(seconds: 10))
library;

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seating_generator_web/core/auth/auth_notifier.dart';
import 'package:seating_generator_web/core/auth/data/auth_repository_impl.dart';
import 'package:seating_generator_web/core/auth/domain/models/password_reset_model.dart';
import 'package:seating_generator_web/core/network/http_client.dart';
import 'package:seating_generator_web/feature/auth/domain/interactors/login_interactor.dart';
import 'package:seating_generator_web/feature/auth/ui/forgot_password_body/forgot_password_bloc.dart';
import 'package:seating_generator_web/feature/auth/ui/forgot_password_body/forgot_password_events.dart';
import 'package:seating_generator_web/feature/auth/ui/forgot_password_body/forgot_password_state.dart';
import 'package:seating_generator_web/feature/auth/ui/reset_password_body/reset_password_bloc.dart';
import 'package:seating_generator_web/feature/auth/ui/reset_password_body/reset_password_events.dart';
import 'package:seating_generator_web/feature/auth/ui/reset_password_body/reset_password_state.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

import 'fake_auth_server.dart';

const _forgot = '/api/forgotPassword';
const _reset = '/api/resetPassword';
const _email = 'user@mail.ru';

class _RecordingObserver extends BlocObserver {
  final errors = <Object>[];

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    errors.add(error);
    super.onError(bloc, error, stackTrace);
  }
}

class _RecordingRouter implements ForgotPasswordPageRouter, ResetPasswordPageRouter {
  final opened = <String>[];

  @override
  void openLoginPage() => opened.add('login');

  @override
  void openMainPage() => opened.add('main');

  @override
  void openResetPasswordPage(String email) => opened.add('reset $email');
}

void main() {
  late FakeAuthServer server;
  late AuthRepositoryImpl repository;
  late _RecordingObserver observer;
  late _RecordingRouter router;

  final failures = <(String, Handler, Matcher)>[
    ('ответ 429', (_) => status(429), isA<RequestError>().having((e) => e.message, 'message', 'error 429')),
    ('ответ 500', (_) => status(500), isA<RequestError>().having((e) => e.message, 'message', 'error 500')),
    ('ошибка сети', offline, isA<DioException>()),
  ];

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    server = FakeAuthServer();
    repository = AuthRepositoryImpl(launchApp(server));
    router = _RecordingRouter();

    final previousObserver = Bloc.observer;
    Bloc.observer = observer = _RecordingObserver();
    addTearDown(() => Bloc.observer = previousObserver);
  });

  /// Bloc повторно бросает ошибку обработчика в зону, где он создан, и без отдельной зоны тест упал бы.
  B create<B extends BlocBase<Object?>>(B Function() build) {
    final bloc = runZonedGuarded(build, (_, __) {})!;
    addTearDown(bloc.close);
    return bloc;
  }

  group('AuthRepository', () {
    for (final (name, handler, error) in failures) {
      test('$name доходит до вызывающего кода', () async {
        server.handlers[_forgot] = handler;
        server.handlers[_reset] = handler;

        await expectLater(repository.forgotPassword(_email), throwsA(error));
        await expectLater(repository.resetPassword('1234', _email, 'new-password'), throwsA(error));
      });
    }

    for (final (error, expected) in [
      (ForgotPasswordEventOut_Error.noError, const ForgotPasswordModel.success()),
      (ForgotPasswordEventOut_Error.emailNotFound, const ForgotPasswordModel.error()),
    ]) {
      test('forgotPassword: $error', () async {
        server.handlers[_forgot] = (_) => ok(ForgotPasswordEventOut(error: error));

        expect(await repository.forgotPassword(_email), expected);
        expect(ForgotPasswordEvent.fromBuffer(server.to(_forgot).single.body).email, _email);
      });
    }

    for (final (error, expected) in [
      (ResetPasswordEventOut_Error.noError, const ResetPasswordModel.success()),
      (ResetPasswordEventOut_Error.invalidToken, const ResetPasswordModel.error(ResetPasswordError.invalidToken)),
      (ResetPasswordEventOut_Error.weakPassword, const ResetPasswordModel.error(ResetPasswordError.weakPassword)),
    ]) {
      test('resetPassword: $error', () async {
        server.handlers[_reset] = (_) => ok(ResetPasswordEventOut(error: error));

        expect(await repository.resetPassword('1234', _email, 'new-password'), expected);
        final event = ResetPasswordEvent.fromBuffer(server.to(_reset).single.body);
        expect((event.token, event.email, event.newPassword), ('1234', _email, 'new-password'));
      });
    }
  });

  group('ForgotPasswordBloc', () {
    late ForgotPasswordBloc bloc;
    late List<ForgotPasswordState> states;

    setUp(() {
      bloc = create(() => ForgotPasswordBloc(repository, router));
      states = [];
      bloc.stream.listen(states.add);
    });

    void submit() => bloc.add(const ForgotPasswordEvents.submit(email: _email));

    for (final (name, handler, error) in failures) {
      test('$name снимает загрузку и не помечает поле', () async {
        server.handlers[_forgot] = handler;

        submit();
        await pumpEventQueue();

        expect(states, [ForgotPasswordState(isLoading: true), ForgotPasswordState()]);
        expect(observer.errors, [error]);
        expect(router.opened, isEmpty);
      });
    }

    test('ошибка после закрытия не меняет состояние', () async {
      final response = Completer<ResponseBody>();
      server.handlers[_forgot] = (_) => response.future;

      submit();
      await pumpEventQueue();
      await bloc.close();
      response.complete(status(429));
      await pumpEventQueue();

      expect(states, [ForgotPasswordState(isLoading: true)]);
      expect(observer.errors, [isA<RequestError>()]);
    });

    test('неизвестный email помечает поле', () async {
      server.handlers[_forgot] = (_) => ok(ForgotPasswordEventOut(error: ForgotPasswordEventOut_Error.emailNotFound));

      submit();
      await pumpEventQueue();

      expect(states, [ForgotPasswordState(isLoading: true), ForgotPasswordState(hasError: true)]);
      expect(observer.errors, isEmpty);
    });

    test('успешный запрос открывает ввод кода', () async {
      server.handlers[_forgot] = (_) => ok(ForgotPasswordEventOut());

      submit();
      await pumpEventQueue();

      expect(states, [ForgotPasswordState(isLoading: true), ForgotPasswordState(isSuccess: true)]);
      expect(router.opened, ['reset $_email']);
    });
  });

  group('ResetPasswordBloc', () {
    late ResetPasswordBloc bloc;
    late List<ResetPasswordState> states;

    setUp(() {
      bloc = create(
        () => ResetPasswordBloc(repository, LoginInteractor(repository, AuthNotifier()), router, _email),
      );
      states = [];
      bloc.stream.listen(states.add);
    });

    void submit() => bloc.add(
          const ResetPasswordEvents.submit(token: '1234', email: _email, newPassword: 'new-password'),
        );

    for (final (name, handler, error) in failures) {
      test('$name снимает загрузку и не помечает поле', () async {
        server.handlers[_reset] = handler;

        submit();
        await pumpEventQueue();

        expect(states, [ResetPasswordState(isLoading: true), ResetPasswordState()]);
        expect(observer.errors, [error]);
        expect(router.opened, isEmpty);
      });
    }

    test('ошибка после закрытия не меняет состояние', () async {
      final response = Completer<ResponseBody>();
      server.handlers[_reset] = (_) => response.future;

      submit();
      await pumpEventQueue();
      await bloc.close();
      response.complete(status(429));
      await pumpEventQueue();

      expect(states, [ResetPasswordState(isLoading: true)]);
      expect(observer.errors, [isA<RequestError>()]);
    });

    for (final (serverError, error) in [
      (ResetPasswordEventOut_Error.invalidToken, ResetPasswordError.invalidToken),
      (ResetPasswordEventOut_Error.weakPassword, ResetPasswordError.weakPassword),
    ]) {
      test('$serverError помечает поле', () async {
        server.handlers[_reset] = (_) => ok(ResetPasswordEventOut(error: serverError));

        submit();
        await pumpEventQueue();

        expect(states, [ResetPasswordState(isLoading: true), ResetPasswordState(error: error)]);
        expect(observer.errors, isEmpty);
      });
    }

    test('после смены пароля выполняется вход', () async {
      server.handlers[_reset] = (_) => ok(ResetPasswordEventOut());
      server.handlers['/api/login'] = (_) => ok(LoginEventOut(token: 'token', refreshToken: 'refresh-1', id: 7));

      submit();
      await pumpEventQueue();

      expect(states, [ResetPasswordState(isLoading: true), ResetPasswordState()]);
      expect(router.opened, ['main']);
    });
  });
}
