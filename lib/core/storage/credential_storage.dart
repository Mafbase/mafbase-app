/// Почта и пароль, сохранённые прежними версиями приложения. Нужны один раз, чтобы открыть сессию без участия
/// пользователя; новые пароли не сохраняются.
abstract class CredentialStorage {
  Future<Credentials?> read();

  Future<void> cleanup();
}

class Credentials {
  final String login;
  final String password;

  Credentials(this.login, this.password);
}
