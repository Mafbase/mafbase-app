import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:seating_generator_web/shared/player/domain/models/player_model.dart';

part 'gomafia_import_option.freezed.dart';

/// Откуда игрок попал в варианты: кандидат от бэкенда или результат поиска.
enum GomafiaImportMatch { sameNickname, similar, found }

/// Вариант ответа на вопрос «кто это?».
@freezed
sealed class GomafiaImportOption with _$GomafiaImportOption {
  /// [isNicknameTaken] — ник GoMafia уже занят в mafbase, для нового игрока нужен другой ник.
  const factory GomafiaImportOption.newPlayer({required bool isNicknameTaken}) = GomafiaImportOptionNewPlayer;

  const factory GomafiaImportOption.player(PlayerModel player, {required GomafiaImportMatch match}) =
      GomafiaImportOptionPlayer;
}

extension GomafiaImportPlayerExt on PlayerModel {
  /// Ник ФСМ, который заменится на [nickname], если связать с ним этого игрока; null — замены не будет.
  String? fsmNicknameReplacedBy(String nickname) {
    final current = fsmNickaname;
    if (current == null || current.isEmpty || current.toLowerCase() == nickname.toLowerCase()) return null;
    return current;
  }
}
