import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_option.dart';
import 'package:seating_generator_web/shared/player/domain/models/player_model.dart';
import 'package:seating_generator_web/shared/tournament/domain/models/gomafia_not_found_player_model.dart';

part 'gomafia_import_wizard_state.freezed.dart';

/// [players] — ещё не разобранные ники, первый из них сейчас на экране.
/// [searchResults] — найденные по [searchQuery] игроки; null, пока поиск идёт.
@freezed
abstract class GomafiaImportWizardState with _$GomafiaImportWizardState {
  const GomafiaImportWizardState._();

  const factory GomafiaImportWizardState({
    required List<GomafiaNotFoundPlayerModel> players,
    required int total,
    @Default(0) int answered,
    @Default('') String searchQuery,
    List<PlayerModel>? searchResults,
    @Default(false) bool isSearchFailed,
    @Default(0) int highlightedIndex,
    @Default(false) bool isSaving,
    @Default(false) bool isBulkCreating,
  }) = _GomafiaImportWizardState;

  factory GomafiaImportWizardState.initial(List<GomafiaNotFoundPlayerModel> players) =>
      GomafiaImportWizardState(players: players, total: players.length);

  GomafiaNotFoundPlayerModel get current => players.first;

  bool get isLast => players.length == 1;

  bool get isSearchMode => searchQuery.isNotEmpty;

  bool get isBusy => isSaving || isBulkCreating;

  /// Сколько игроков создаст массовое действие: ники, которые уже заняты, оно пропускает.
  int get bulkCreatableCount => players.where((player) => !player.isNicknameTaken).length;

  List<GomafiaImportOption> get options {
    final newPlayer = GomafiaImportOption.newPlayer(isNicknameTaken: current.isNicknameTaken);
    if (isSearchMode) {
      return [
        for (final player in searchResults ?? const <PlayerModel>[])
          GomafiaImportOption.player(player, match: GomafiaImportMatch.found),
        newPlayer,
      ];
    }

    final candidates = [
      for (final candidate in current.candidates)
        GomafiaImportOption.player(
          candidate.player,
          match: candidate.isSameNickname ? GomafiaImportMatch.sameNickname : GomafiaImportMatch.similar,
        ),
    ];
    return current.isNicknameTaken ? [...candidates, newPlayer] : [newPlayer, ...candidates];
  }

  /// null — выделять нечего: результаты поиска ещё не пришли.
  int? get highlighted {
    if (isSearchMode && searchResults == null) return null;
    return highlightedIndex.clamp(0, options.length - 1);
  }
}
