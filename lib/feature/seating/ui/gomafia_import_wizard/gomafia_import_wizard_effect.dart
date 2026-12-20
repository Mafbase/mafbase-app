import 'package:seating_generator_web/shared/player/domain/models/player_model.dart';

sealed class GomafiaImportWizardEffect {
  const GomafiaImportWizardEffect();
}

/// У [player] уже другой ник ФСМ: перед заменой на [nickname] нужно подтверждение.
final class GomafiaImportWizardEffectConfirmReplace extends GomafiaImportWizardEffect {
  final PlayerModel player;
  final String nickname;

  const GomafiaImportWizardEffectConfirmReplace({required this.player, required this.nickname});
}

/// Ник [nickname] занят: для нового игрока нужно спросить другой.
final class GomafiaImportWizardEffectAskNickname extends GomafiaImportWizardEffect {
  final String nickname;

  const GomafiaImportWizardEffectAskNickname(this.nickname);
}

/// Все ники разобраны, можно повторить загрузку рассадки.
final class GomafiaImportWizardEffectFinished extends GomafiaImportWizardEffect {
  const GomafiaImportWizardEffectFinished();
}
