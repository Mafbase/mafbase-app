import 'package:seating_generator_web/core/auth/auth_notifier.dart';
import 'package:seating_generator_web/core/auth/auth_notifier_model.dart';
import 'package:seating_generator_web/core/auth/auth_session.dart';
import 'package:seating_generator_web/core/domain/base_interactor.dart';

class LogoutInteractor extends BaseInteractor {
  final AuthSession _session;
  final AuthNotifier _authNotifier;

  LogoutInteractor(this._session, this._authNotifier);

  Future call() => wrap(_session.end).whenComplete(
        () => _authNotifier.value = const AuthNotifierModel.unauthorized(),
      );

  @override
  String get interactorName => 'LogoutInteractor';
}
