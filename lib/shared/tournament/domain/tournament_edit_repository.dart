import 'dart:ui' show Rect;

import 'package:seating_generator_web/shared/tournament/domain/models/ci_scheme_model.dart';
import 'package:seating_generator_web/shared/tournament/domain/models/gomafia_not_found_player_model.dart';
import 'package:seating_generator_web/shared/game/domain/models/game_result_model.dart';
import 'package:seating_generator_web/shared/player/domain/models/player_model.dart';
import 'package:seating_generator_web/shared/tournament/domain/models/tournament_settings_model.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';
import 'package:seating_generator_web/utils.dart';

abstract class TournamentEditRepository {
  Future<List<Pair<PlayerModel, PlayerModel>>> getSeparations({
    required int tournamentId,
  });

  Future insertSeparation({
    required int tournamentId,
    required PlayerModel player1,
    required PlayerModel player2,
  });

  Future deleteSeparation({
    required int tournamentId,
    required PlayerModel player1,
    required PlayerModel player2,
  });

  Future<List<CiSchemeModel>> getCiSchemeModels();

  Future<List<List<GameResultModel>>> getResultModels({
    required int tournamentId,
    RatingScheme? ratingScheme,
  });

  Future<TournamentSettingsModel> getSettings({required int tournamentId});

  Future updateSetting({
    required int tournamentId,
    required TournamentSettingsModel settings,
  });

  Future setFinalPlayers({
    required List<PlayerModel> players,
    required int tournamentId,
  });

  Future<List<PlayerModel>> getFinalPlayers({required int tournamentId});

  Future generateFinalGames({required int tournamentId});

  Future<void> generateSwissGame({
    required int tournamentId,
    required int game,
  });

  /// Загружает рассадку с GoMafia и возвращает ники, которых нет в mafbase. Пустой список — рассадка загружена.
  Future<List<GomafiaNotFoundPlayerModel>> getGomafiaSeating({
    required int tournamentId,
    required int gomafiaId,
  });

  /// Описание турнира перезаписывается целиком: ссылки ВК, если они были, сбросятся.
  Future<void> setGomafiaUrl({
    required int tournamentId,
    required String gomafiaUrl,
  });

  Future<void> downloadPlayersSeating({required int tournamentId, Rect? sharePositionOrigin});

  Future<void> downloadTablesSeating({required int tournamentId, Rect? sharePositionOrigin});

  Future<void> downloadCrossStats({required int tournamentId, Rect? sharePositionOrigin});

  Future<void> substitutePlayer({
    required int tournamentId,
    required int oldPlayerId,
    required int newPlayerId,
    required List<int> games,
  });

  Future<void> editSeating({
    required int tournamentId,
    required int game,
    required int table,
    required List<int> playerIds,
    required int refereeId,
  });
}
