import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/app/router.dart';
import 'package:seating_generator_web/common/bloc_extension.dart';
import 'package:seating_generator_web/feature/auth/domain/interactors/login_interactor.dart';
import 'package:seating_generator_web/core/auth/domain/models/login_model.dart';
import 'package:seating_generator_web/core/auth/domain/models/password_reset_model.dart';
import 'package:seating_generator_web/core/auth/domain/auth_repository.dart';
import 'package:seating_generator_web/feature/auth/ui/reset_password_body/reset_password_events.dart';
import 'package:seating_generator_web/feature/auth/ui/reset_password_body/reset_password_state.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvents, ResetPasswordState> {
  final AuthRepository _authRepository;
  final LoginInteractor _loginInteractor;
  final ResetPasswordPageRouter router;
  final String email;

  ResetPasswordBloc(
    this._authRepository,
    this._loginInteractor,
    this.router,
    this.email,
  ) : super(ResetPasswordState()) {
    on<Submit>(_onSubmit);
    on<BackButtonTapped>(_onBackButtonTapped);
  }

  Future _onSubmit(
    Submit event,
    Emitter<ResetPasswordState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final resetResult = await _authRepository.resetPassword(
        event.token,
        event.email,
        event.newPassword,
      );

      await resetResult.when(
        success: () async {
          TextInput.finishAutofillContext();
          // После успешного сброса пароля автоматически входим в аккаунт
          final loginResult = await _loginInteractor.run(
            event.email,
            event.newPassword,
          );

          if (loginResult is Success) {
            emit(state.copyWith(isLoading: false));
            router.openMainPage();
          } else {
            // Если вход не удался, все равно переходим на страницу логина
            emit(state.copyWith(isLoading: false));
            router.openLoginPage();
          }
        },
        error: (error) {
          emit(state.copyWith(isLoading: false, error: error));
        },
      );
    } finally {
      if (state.isLoading) emit(state.copyWith(isLoading: false));
    }
  }

  Future _onBackButtonTapped(
    BackButtonTapped event,
    Emitter<ResetPasswordState> emit,
  ) async {
    TextInput.finishAutofillContext(shouldSave: false);
    router.openLoginPage();
  }
}

abstract class ResetPasswordPageRouter {
  void openLoginPage();
  void openMainPage();
}

class ResetPasswordPageRouterImpl implements ResetPasswordPageRouter {
  final BuildContext _context;

  const ResetPasswordPageRouterImpl(this._context);

  @override
  void openLoginPage() {
    _context.router.push(LoginPageRoute());
  }

  @override
  void openMainPage() {
    _context.router.replaceAll([const ClubsRoute()]);
  }
}
