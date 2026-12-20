import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';
import 'package:seating_generator_web/shared/player/domain/models/player_model.dart';

part 'gomafia_not_found_player_model.freezed.dart';

/// Ник из рассадки GoMafia, которого нет среди ников ФСМ в mafbase, и похожие игроки mafbase — лучшие первыми.
@freezed
abstract class GomafiaNotFoundPlayerModel with _$GomafiaNotFoundPlayerModel {
  const GomafiaNotFoundPlayerModel._();

  const factory GomafiaNotFoundPlayerModel({
    required String nickname,
    @Default([]) List<GomafiaPlayerCandidateModel> candidates,
  }) = _GomafiaNotFoundPlayerModel;

  factory GomafiaNotFoundPlayerModel.fromProto(GomafiaNotFoundPlayer proto) => GomafiaNotFoundPlayerModel(
        nickname: proto.nickname,
        candidates: proto.candidates.map(GomafiaPlayerCandidateModel.fromProto).toList(),
      );

  /// Бэкенд без поиска похожих игроков присылает только ники в `notFound`.
  static List<GomafiaNotFoundPlayerModel> listFromProto(TakeGomafiaSeatingEventOut proto) =>
      proto.notFoundPlayers.isNotEmpty
          ? proto.notFoundPlayers.map(GomafiaNotFoundPlayerModel.fromProto).toList()
          : proto.notFound.map((nickname) => GomafiaNotFoundPlayerModel(nickname: nickname)).toList();

  /// В mafbase уже есть игрок с этим ником, нового с таким же ником не создать.
  bool get isNicknameTaken => candidates.any((candidate) => candidate.isSameNickname);
}

@freezed
abstract class GomafiaPlayerCandidateModel with _$GomafiaPlayerCandidateModel {
  const factory GomafiaPlayerCandidateModel({
    required PlayerModel player,
    @Default(false) bool isSameNickname,
  }) = _GomafiaPlayerCandidateModel;

  factory GomafiaPlayerCandidateModel.fromProto(GomafiaPlayerCandidate proto) => GomafiaPlayerCandidateModel(
        player: PlayerModel.fromProto(proto.player),
        isSameNickname: proto.match == GomafiaPlayerCandidate_Match.sameNickname,
      );
}
