import 'package:seating_generator_web/shared/tournament/domain/models/gomafia_not_found_player_model.dart';

sealed class SeatingPageEffect {
  factory SeatingPageEffect.fixPlayers(
    List<GomafiaNotFoundPlayerModel> players,
    int gomafiaId,
  ) = SeatingPageEffectFixPlayers;
}

class SeatingPageEffectFixPlayers implements SeatingPageEffect {
  final List<GomafiaNotFoundPlayerModel> players;
  final int gomafiaId;

  SeatingPageEffectFixPlayers(this.players, this.gomafiaId);
}
