@Timeout(Duration(seconds: 10))
library;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/app/di/dependency_scope.dart';
import 'package:seating_generator_web/app/localization_delegates.dart';
import 'package:seating_generator_web/common/theme/app_theme.dart';
import 'package:seating_generator_web/core/auth/auth_notifier.dart';
import 'package:seating_generator_web/core/auth/domain/auth_repository.dart';
import 'package:seating_generator_web/core/auth/domain/models/login_model.dart';
import 'package:seating_generator_web/core/auth/domain/models/password_reset_model.dart';
import 'package:seating_generator_web/core/auth/domain/models/sign_up_model.dart';
import 'package:seating_generator_web/feature/auth/domain/interactors/login_interactor.dart';
import 'package:seating_generator_web/feature/auth/domain/interactors/sign_up_interactor.dart';
import 'package:seating_generator_web/feature/auth/ui/login_bloc.dart';
import 'package:seating_generator_web/feature/auth/ui/login_body/login_body.dart';
import 'package:seating_generator_web/feature/auth/ui/login_events.dart';
import 'package:seating_generator_web/feature/auth/ui/reset_password_body/reset_password_bloc.dart';
import 'package:seating_generator_web/feature/auth/ui/reset_password_body/reset_password_events.dart';
import 'package:seating_generator_web/feature/auth/ui/sign_up_body/sign_up_bloc.dart';
import 'package:seating_generator_web/feature/auth/ui/sign_up_body/sign_up_events.dart';
import 'package:seating_generator_web/l10n/app_localizations.dart';

const _email = 'player@example.com';
const _password = 'Password1';

const _save = 'save';
const _discard = 'discard';

class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository({
    this.loginResult = const LoginModel.success(userId: 1),
    this.signUpResult = const SignUpModel(),
    this.resetResult = const ResetPasswordModel.success(),
  });

  final LoginModel loginResult;
  final SignUpModel signUpResult;
  final ResetPasswordModel resetResult;

  @override
  Future<LoginModel> login(String email, String password) async => loginResult;

  @override
  Future<SignUpModel> signUp(String email, String password) async => signUpResult;

  @override
  Future<ResetPasswordModel> resetPassword(String token, String email, String newPassword) async => resetResult;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RecordingRouter implements LoginPageRouter, SignUpPageRouter, ResetPasswordPageRouter {
  _RecordingRouter(this.log);

  final List<String> log;

  @override
  void openMainPage() => log.add('main');

  @override
  void openLoginPage() => log.add('login');

  @override
  void openForgotPasswordPage() => log.add('forgotPassword');

  @override
  void openSignUpPage() => log.add('signUp');

  @override
  void openVerificationPage(int id) => log.add('verification');
}

class _TestRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: PageInfo('TestLoginRoute', builder: (_) => const LoginPageBody()), path: '/'),
      ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<String> log;

  setUp(() => log = []);

  void recordAutofill() {
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.textInput, (call) async {
      if (call.method == 'TextInput.finishAutofillContext') log.add(call.arguments == true ? _save : _discard);
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(SystemChannels.textInput, null));
  }

  group('login', () {
    Future<void> run(LoginEvent event, {LoginModel result = const LoginModel.success(userId: 1)}) async {
      recordAutofill();
      final bloc = LoginBloc(
        LoginInteractor(_FakeAuthRepository(loginResult: result), AuthNotifier()),
        _RecordingRouter(log),
      );
      bloc.add(event);
      await pumpEventQueue();
      await bloc.close();
    }

    const submit = LoginEvent.loginButtonTapped(email: _email, password: _password);

    test('wrong password is not offered for saving', () async {
      await run(submit, result: const LoginModel.error());
      expect(log, isEmpty);
    });

    test('password is offered for saving after a successful login', () async {
      await run(submit);
      expect(log, [_save, 'main']);
    });

    test('password is offered for saving when only the email is not verified', () async {
      await run(submit, result: const LoginModel.needVerification(id: 5));
      expect(log, [_save, 'verification']);
    });

    test('entered password is discarded on the way to password recovery and sign up', () async {
      await run(const LoginEvent.forgotPasswordTapped());
      await run(const LoginEvent.signUpButtonTapped());
      expect(log, [_discard, 'forgotPassword', _discard, 'signUp']);
    });
  });

  group('sign up', () {
    Future<void> run(SignUpEvents event, {SignUpModel result = const SignUpModel()}) async {
      recordAutofill();
      final repository = _FakeAuthRepository(signUpResult: result);
      final bloc = SignUpBloc(
        SignUpInteractor(repository),
        LoginInteractor(repository, AuthNotifier()),
        _RecordingRouter(log),
      );
      bloc.add(event);
      await pumpEventQueue();
      await bloc.close();
    }

    const submit = SignUpEvents.signUpButtonTapped(email: _email, password: _password);

    for (final error in [ErrorEnum.emailExist, ErrorEnum.weakPassword]) {
      test('password is not offered for saving on ${error.name}', () async {
        await run(submit, result: SignUpModel(error: error));
        expect(log, isEmpty);
      });
    }

    test('password is offered for saving after a successful sign up', () async {
      await run(submit);
      expect(log, [_save, 'main']);
    });

    test('password is offered for saving when the email has to be verified', () async {
      await run(submit, result: const SignUpModel(error: ErrorEnum.needVerification, id: 5));
      expect(log, [_save, 'verification']);
    });

    test('entered password is discarded on the way back to login', () async {
      await run(const SignUpEvents.backButtonTapped());
      expect(log, [_discard, 'login']);
    });
  });

  group('reset password', () {
    Future<void> run(
      ResetPasswordEvents event, {
      ResetPasswordModel result = const ResetPasswordModel.success(),
    }) async {
      recordAutofill();
      final repository = _FakeAuthRepository(resetResult: result);
      final bloc = ResetPasswordBloc(
        repository,
        LoginInteractor(repository, AuthNotifier()),
        _RecordingRouter(log),
        _email,
      );
      bloc.add(event);
      await pumpEventQueue();
      await bloc.close();
    }

    const submit = ResetPasswordEvents.submit(token: '123456', email: _email, newPassword: _password);

    test('new password is not offered for saving when the code is wrong', () async {
      await run(submit, result: const ResetPasswordModel.error(ResetPasswordError.invalidToken));
      expect(log, isEmpty);
    });

    test('new password is offered for saving after a successful reset', () async {
      await run(submit);
      expect(log, [_save, 'main']);
    });

    test('entered password is discarded on the way back to login', () async {
      await run(const ResetPasswordEvents.backButtonTapped());
      expect(log, [_discard, 'login']);
    });
  });

  testWidgets('login page never asks to save a wrong password, even when it is closed', (tester) async {
    await tester.pumpWidget(
      DependencyScopeWidget(
        scope: DependencyScope(
          overrides: {AuthRepository: _FakeAuthRepository(loginResult: const LoginModel.error())},
        ),
        child: MaterialApp.router(
          theme: AppTheme.light(isMobile: false),
          locale: const Locale('ru'),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: _TestRouter().config(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final fields = find.byType(EditableText);
    await tester.enterText(fields.at(0), _email);
    await tester.enterText(fields.at(1), _password);
    final button = find.byKey(const Key('auth_button'));
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();

    final l10n = lookupAppLocalizations(const Locale('ru'));
    expect(find.text(l10n.invalidEmailOrPassword), findsOneWidget);

    Iterable<Object?> finishCalls() => tester.testTextInput.log
        .where((call) => call.method == 'TextInput.finishAutofillContext')
        .map((call) => call.arguments);
    expect(finishCalls(), isEmpty);

    await tester.pumpWidget(const SizedBox());

    expect(finishCalls(), [false]);
  });
}
