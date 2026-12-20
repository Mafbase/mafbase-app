import 'dart:async';

import 'package:seating_generator_web/shared/player/domain/models/player_model.dart';
import 'package:seating_generator_web/shared/player/domain/players_repository.dart';
import 'package:seating_generator_web/shared/tournament/domain/models/gomafia_not_found_player_model.dart';

const fox = PlayerModel(id: 1, nickname: 'Лиса');
const foxOmsk = PlayerModel(id: 2, nickname: 'Лис_Омск', fsmNickaname: 'lis_omsk');
const phantom = PlayerModel(id: 3, nickname: 'Фантом');
const holmes = PlayerModel(id: 4, nickname: 'Холмс');
const holmesTver = PlayerModel(id: 5, nickname: 'Холмс_Тверь', fsmNickaname: 'Holmes');

/// «Лисица» — похожие ники, «Шерлок» — без кандидатов, «Фантом» — ник уже занят.
const vixen = GomafiaNotFoundPlayerModel(
  nickname: 'Лисица',
  candidates: [
    GomafiaPlayerCandidateModel(player: fox),
    GomafiaPlayerCandidateModel(player: foxOmsk),
  ],
);
const sherlock = GomafiaNotFoundPlayerModel(nickname: 'Шерлок');
const phantomNick = GomafiaNotFoundPlayerModel(
  nickname: 'Фантом',
  candidates: [GomafiaPlayerCandidateModel(player: phantom, isSameNickname: true)],
);

/// Запросы игроков без сети. [error] — ответ backend с ошибкой, [pending] задерживает сохранение.
class FakePlayersRepository implements PlayersRepository {
  final created = <PlayerModel>[];
  final edited = <PlayerModel>[];
  final searches = <String>[];
  List<PlayerModel> searchResults = const [];
  Object? error;
  Completer<void>? pending;
  var _nextId = 100;

  @override
  Future<int> createPlayer(PlayerModel player) async {
    await pending?.future;
    if (error case final error?) throw error;
    created.add(player);
    return _nextId++;
  }

  @override
  Future<void> editPlayer(PlayerModel player) async {
    await pending?.future;
    if (error case final error?) throw error;
    edited.add(player);
  }

  @override
  Future<List<PlayerModel>> searchPlayers(String search, {int limit = 5, int offset = 0}) async {
    searches.add(search);
    return searchResults;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
