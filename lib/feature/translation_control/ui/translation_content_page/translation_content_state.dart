import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:seating_generator_web/feature/photo_themes/domain/models/photo_theme_model.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

part 'translation_content_state.freezed.dart';

/// Наибольшее число фолов, которое хранится у игрока; четвёртый фол оператор отмечает статусом «Удалён».
const maxPlayerFouls = 3;

@freezed
abstract class TranslationContentState with _$TranslationContentState {
  const TranslationContentState._();

  const factory TranslationContentState({
    List<PlayerRole>? roles,
    List<PlayerStatus>? statuses,
    List<String>? images,
    List<String>? nicknames,
    @Default(<int>[]) List<int> fouls,
    @Default(<bool>[]) List<bool> technicalFouls,
    @Default(0) int game,
    @Default(0) int totalGames,
    @Default(BroadcastPhase.day) BroadcastPhase broadcastPhase,
    @Default(<int>{}) Set<int> editingSlots,
    int? activePhotoThemeId,
    @Default(<PhotoThemeModel>[]) List<PhotoThemeModel> availableThemes,
    ObsSceneMapping? obsScenes,
    ObsState? obs,
  }) = _TranslationContentState;
}

extension TranslationContentStateExt on TranslationContentState {
  bool isNotEmpty() {
    return roles != null && statuses != null && images != null && nicknames != null;
  }

  /// Фолы игрока на месте [index]; пока сервер не присылает фолы, список пуст и это значит «нет фолов».
  int foulsOf(int index) => index < fouls.length ? fouls[index].clamp(0, maxPlayerFouls) : 0;

  bool hasTechnicalFoul(int index) => index < technicalFouls.length && technicalFouls[index];
}
