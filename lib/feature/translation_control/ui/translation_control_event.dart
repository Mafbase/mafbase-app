import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';

part 'translation_control_event.freezed.dart';

@freezed
abstract class TranslationControlEvent with _$TranslationControlEvent {
  const factory TranslationControlEvent.changeRole({
    required int index,
    required PlayerRole role,
  }) = TranslationControlEventChangeRole;

  const factory TranslationControlEvent.changeStatus({
    required int index,
    required PlayerStatus status,
  }) = TranslationControlEventChangeStatus;

  /// [fouls] — новое число фолов игрока на месте [index], от 0 до 3.
  const factory TranslationControlEvent.changeFouls({
    required int index,
    required int fouls,
  }) = TranslationControlEventChangeFouls;

  const factory TranslationControlEvent.changeTechnicalFoul({
    required int index,
    required bool technicalFoul,
  }) = TranslationControlEventChangeTechnicalFoul;

  const factory TranslationControlEvent.selectGame({
    required int gameIndex,
  }) = TranslationControlEventSelectGame;

  const factory TranslationControlEvent.changeBroadcastPhase({
    required BroadcastPhase phase,
  }) = TranslationControlEventChangeBroadcastPhase;

  const factory TranslationControlEvent.changeObsScenes({
    required ObsSceneMapping mapping,
  }) = TranslationControlEventChangeObsScenes;

  const factory TranslationControlEvent.stateReceived({
    required SeatingContent event,
  }) = TranslationControlEventStateReceived;

  const factory TranslationControlEvent.pageOpened() = TranslationControlEventPageOpened;
}
