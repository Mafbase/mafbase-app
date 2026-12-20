import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_option.dart';
import 'package:seating_generator_web/shared/player/domain/models/player_model.dart';

sealed class GomafiaImportWizardEvent {
  const GomafiaImportWizardEvent();
}

final class GomafiaImportWizardEventSearchChanged extends GomafiaImportWizardEvent {
  final String query;

  const GomafiaImportWizardEventSearchChanged(this.query);
}

final class GomafiaImportWizardEventHighlightMoved extends GomafiaImportWizardEvent {
  final int delta;

  const GomafiaImportWizardEventHighlightMoved(this.delta);
}

final class GomafiaImportWizardEventOptionChosen extends GomafiaImportWizardEvent {
  final GomafiaImportOption option;

  const GomafiaImportWizardEventOptionChosen(this.option);
}

/// Организатор согласился заменить ник ФСМ у [player] на текущий ник GoMafia.
final class GomafiaImportWizardEventReplaceConfirmed extends GomafiaImportWizardEvent {
  final PlayerModel player;

  const GomafiaImportWizardEventReplaceConfirmed(this.player);
}

/// Ник для нового игрока вместо занятого ника GoMafia.
final class GomafiaImportWizardEventNewNicknameEntered extends GomafiaImportWizardEvent {
  final String nickname;

  const GomafiaImportWizardEventNewNicknameEntered(this.nickname);
}

final class GomafiaImportWizardEventCreateAllRequested extends GomafiaImportWizardEvent {
  const GomafiaImportWizardEventCreateAllRequested();
}
