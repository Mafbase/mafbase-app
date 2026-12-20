import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:seating_generator_web/common/bloc_extension.dart';
import 'package:seating_generator_web/common/widgets/player_autocomplete/player_autocomplete_bloc.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_option.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_effect.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_event.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_state.dart';
import 'package:seating_generator_web/shared/player/domain/models/player_model.dart';
import 'package:seating_generator_web/shared/player/domain/players_repository.dart';
import 'package:seating_generator_web/shared/tournament/domain/models/gomafia_not_found_player_model.dart';

typedef _Emit = Emitter<GomafiaImportWizardState>;

/// Разбор ников из рассадки GoMafia, которых нет в mafbase. Каждый ответ сразу сохраняется на бэкенде, поэтому
/// закрытие мастера сделанное не теряет: при следующей загрузке придут только неразобранные ники.
class GomafiaImportWizardBloc extends Bloc<GomafiaImportWizardEvent, GomafiaImportWizardState>
    with EffectEmitter<GomafiaImportWizardEffect, GomafiaImportWizardState> {
  static const searchLimit = 5;

  final PlayersRepository _playersRepository;

  GomafiaImportWizardBloc({
    required List<GomafiaNotFoundPlayerModel> players,
    required PlayersRepository playersRepository,
  })  : _playersRepository = playersRepository,
        super(GomafiaImportWizardState.initial(players)) {
    on<GomafiaImportWizardEventSearchChanged>(_onSearchChanged, transformer: restartable());
    on<GomafiaImportWizardEventHighlightMoved>(_onHighlightMoved);
    on<GomafiaImportWizardEventOptionChosen>(_onOptionChosen);
    on<GomafiaImportWizardEventReplaceConfirmed>(_onReplaceConfirmed);
    on<GomafiaImportWizardEventNewNicknameEntered>(_onNewNicknameEntered);
    on<GomafiaImportWizardEventCreateAllRequested>(_onCreateAllRequested);
  }

  /// Ошибка поиска не показывается диалогом: поиск идёт на каждый ввод, вместо результатов будет подсказка.
  Future<void> _onSearchChanged(GomafiaImportWizardEventSearchChanged event, _Emit emit) async {
    final query = event.query.trim();
    if (query == state.searchQuery) return;

    emit(state.copyWith(searchQuery: query, searchResults: null, isSearchFailed: false, highlightedIndex: 0));
    if (query.isEmpty) return;

    await Future<void>.delayed(PlayerAutoCompleteBloc.searchDebounce);
    if (emit.isDone) return;
    try {
      final results = await _playersRepository.searchPlayers(query, limit: searchLimit);
      if (emit.isDone || state.searchQuery != query) return;
      emit(state.copyWith(searchResults: results, highlightedIndex: 0));
    } catch (_) {
      if (emit.isDone || state.searchQuery != query) return;
      emit(state.copyWith(searchResults: const [], isSearchFailed: true));
    }
  }

  void _onHighlightMoved(GomafiaImportWizardEventHighlightMoved event, _Emit emit) {
    final highlighted = state.highlighted;
    if (highlighted == null) return;
    emit(state.copyWith(highlightedIndex: (highlighted + event.delta).clamp(0, state.options.length - 1)));
  }

  /// Выбранный вариант становится выделенным: на нём видно сохранение, и он выделен под диалогом подтверждения.
  Future<void> _onOptionChosen(GomafiaImportWizardEventOptionChosen event, _Emit emit) async {
    if (state.isBusy) return;
    final nickname = state.current.nickname;
    final index = state.options.indexOf(event.option);
    if (index >= 0 && index != state.highlighted) emit(state.copyWith(highlightedIndex: index));

    switch (event.option) {
      case GomafiaImportOptionNewPlayer(isNicknameTaken: true):
        _emitEffect(GomafiaImportWizardEffectAskNickname(nickname));
      case GomafiaImportOptionNewPlayer():
        await _create(emit, nickname);
      case GomafiaImportOptionPlayer(:final player) when player.fsmNicknameReplacedBy(nickname) != null:
        _emitEffect(GomafiaImportWizardEffectConfirmReplace(player: player, nickname: nickname));
      case GomafiaImportOptionPlayer(:final player):
        await _link(emit, player);
    }
  }

  Future<void> _onReplaceConfirmed(GomafiaImportWizardEventReplaceConfirmed event, _Emit emit) async {
    if (state.isBusy) return;
    await _link(emit, event.player);
  }

  Future<void> _onNewNicknameEntered(GomafiaImportWizardEventNewNicknameEntered event, _Emit emit) async {
    final nickname = event.nickname.trim();
    if (state.isBusy || nickname.isEmpty) return;
    await _create(emit, nickname);
  }

  Future<void> _onCreateAllRequested(GomafiaImportWizardEventCreateAllRequested event, _Emit emit) async {
    if (state.isBusy) return;

    emit(state.copyWith(isBulkCreating: true));
    var isFinished = false;
    try {
      for (final player in state.players.where((player) => !player.isNicknameTaken).toList()) {
        // Закрытый мастер отменяет обработчик: оставшихся игроков не создаём.
        if (emit.isDone) return;
        await _playersRepository.createPlayer(PlayerModel(nickname: player.nickname, fsmNickaname: player.nickname));

        final next = _withoutPlayer(player.nickname);
        if (next.players.isEmpty) {
          isFinished = true;
          _finish();
          return;
        }
        emit(next);
      }
    } finally {
      if (!isFinished) emit(state.copyWith(isBulkCreating: false));
    }
  }

  Future<void> _create(_Emit emit, String nickname) {
    final player = PlayerModel(nickname: nickname, fsmNickaname: state.current.nickname);
    return _save(emit, () => _playersRepository.createPlayer(player));
  }

  Future<void> _link(_Emit emit, PlayerModel player) {
    final linked = player.copyWith(fsmNickaname: state.current.nickname);
    return _save(emit, () => _playersRepository.editPlayer(linked), linked: linked);
  }

  /// Ошибку запроса показывает BlocObserver, мастер остаётся на том же нике.
  Future<void> _save(_Emit emit, Future<Object?> Function() request, {PlayerModel? linked}) async {
    emit(state.copyWith(isSaving: true));
    var isSaved = false;
    try {
      await request();
      isSaved = true;
      final next = _withoutPlayer(state.current.nickname, linked: linked);
      if (next.players.isEmpty) {
        _finish();
      } else {
        emit(next.copyWith(isSaving: false));
      }
    } finally {
      if (!isSaved) emit(state.copyWith(isSaving: false));
    }
  }

  /// Состояние без ответа на [nickname]. У игрока [linked] в кандидатах следующих ников обновляется ник ФСМ, чтобы
  /// предупреждение о замене было правдой.
  GomafiaImportWizardState _withoutPlayer(String nickname, {PlayerModel? linked}) {
    final rest = [
      for (final player in state.players)
        if (player.nickname != nickname) linked == null ? player : _withLinkedPlayer(player, linked),
    ];
    final next = state.copyWith(players: rest, answered: state.answered + 1);
    if (rest.isEmpty || rest.first.nickname == state.current.nickname) return next;
    return next.copyWith(searchQuery: '', searchResults: null, isSearchFailed: false, highlightedIndex: 0);
  }

  GomafiaNotFoundPlayerModel _withLinkedPlayer(GomafiaNotFoundPlayerModel player, PlayerModel linked) =>
      player.copyWith(
        candidates: [
          for (final candidate in player.candidates)
            candidate.player.id == linked.id
                ? candidate.copyWith(player: candidate.player.copyWith(fsmNickaname: linked.fsmNickaname))
                : candidate,
        ],
      );

  /// Состояние не меняется: мастер закрывается, а флаг загрузки не даёт ответить на последний ник второй раз.
  void _finish() => _emitEffect(const GomafiaImportWizardEffectFinished());

  void _emitEffect(GomafiaImportWizardEffect effect) {
    if (!isClosed) emitEffect(effect);
  }
}
