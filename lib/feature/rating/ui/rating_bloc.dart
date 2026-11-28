import 'package:seating_generator_web/app/di/dependency_scope.dart';
import 'package:seating_generator_web/common/bloc_extension.dart';
import 'package:seating_generator_web/shared/club/data/club_repository_dependency.dart';
import 'package:seating_generator_web/shared/tournament/data/tournament_result_repository_dependency.dart';
import 'package:seating_generator_web/feature/rating/domain/interactors/download_rating_interactor.dart';
import 'package:seating_generator_web/feature/rating/domain/interactors/get_rating_interactor.dart';
import 'package:seating_generator_web/feature/rating/domain/interactors/get_tournament_rating_interactor.dart';
import 'package:seating_generator_web/shared/club/domain/models/rating_model.dart';
import 'package:seating_generator_web/feature/rating/ui/rating_event.dart';
import 'package:seating_generator_web/feature/rating/ui/rating_router.dart';
import 'package:seating_generator_web/feature/rating/ui/rating_state.dart';

class RatingBloc extends Bloc<RatingEvent, RatingState> {
  final DependencyScope _scope;
  final RatingRouter _router;
  late final DownloadRatingInteractor _downloadRatingInteractor = DownloadRatingInteractor(_scope.clubRepository);
  late final GetRatingInteractor _getRatingRepository = GetRatingInteractor(_scope.clubRepository);
  late final GetTournamentRatingInteractor _getTournamentRatingInteractor = GetTournamentRatingInteractor(
    _scope.tournamentResultRepository,
  );

  RatingBloc({required DependencyScope scope, required RatingRouter router})
      : _scope = scope,
        _router = router,
        super(const RatingState()) {
    on<RatingEventPageOpened>(_onPageOpened);
    on<RatingEventRangeChanged>(_onRangeChanged);
    on<RatingEventGameSelected>(_onGameSelected);
    on<RatingEventDownload>(_onDownloadRatingClicked);
    on<RatingEventDownloadStats>(_onStatsDownload);
  }

  Future<dynamic> _onStatsDownload(RatingEventDownloadStats event, Emitter emit) => _scope.clubRepository.downloadStats(
        clubId: event.clubId,
        range: event.range,
        sharePositionOrigin: event.sharePositionOrigin,
      );

  void _onGameSelected(RatingEventGameSelected event, Emitter emit) {
    final clubId = event.clubId;
    if (clubId != null) {
      _router.openGame(clubId, event.gameId);
      return;
    }

    final tournamentId = event.tournamentId;
    if (tournamentId != null) {
      _router.openTournamentGame(tournamentId, event.gameId);
    }
  }

  Future<void> _onDownloadRatingClicked(RatingEventDownload event, Emitter emit) async {
    await _downloadRatingInteractor.run(
      clubId: event.clubId,
      range: event.range,
      sharePositionOrigin: event.sharePositionOrigin,
    );
  }

  void _onRangeChanged(RatingEventRangeChanged event, Emitter emit) {
    _router.changeRange(
      event.range,
      event.clubId,
      event.tournamentId,
      event.style,
      event.sort,
      event.gameFilter,
      customSortColumnIndex: event.customSortColumnIndex,
    );
  }

  Future<void> _onPageOpened(RatingEventPageOpened event, Emitter emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      final RatingModel rating;
      if (event.clubId != null) {
        rating = await _getRatingRepository.run(clubId: event.clubId!, range: event.range);
      } else if (event.tournamentId != null) {
        rating = await _getTournamentRatingInteractor(tournamentId: event.tournamentId!);
      } else {
        throw ArgumentError();
      }
      final hasCustomColumns = rating.rows.any((row) => row.customColumns.isNotEmpty);
      emit(
        state.copyWith(
          isLoading: false,
          rows: rating.rows,
          clubName: rating.clubName,
          games: rating.games,
          mafiaWins: rating.mafiaWins,
          citizenWins: rating.citizenWins,
          hasCustomColumns: hasCustomColumns,
          range: rating.range ?? event.range,
        ),
      );
    } finally {
      if (!emit.isDone) emit(state.copyWith(isLoading: false));
    }
  }
}
