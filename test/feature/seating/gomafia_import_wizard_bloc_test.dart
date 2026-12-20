import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seating_generator_web/common/widgets/player_autocomplete/player_autocomplete_bloc.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_option.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_bloc.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_effect.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_event.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_state.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';
import 'package:seating_generator_web/shared/player/domain/models/player_model.dart';
import 'package:seating_generator_web/shared/tournament/domain/models/gomafia_not_found_player_model.dart';

import 'gomafia_import_wizard_fixtures.dart';

const _newPlayer = GomafiaImportOption.newPlayer(isNicknameTaken: false);
const _takenNewPlayer = GomafiaImportOption.newPlayer(isNicknameTaken: true);

GomafiaImportOption _similar(PlayerModel player) =>
    GomafiaImportOption.player(player, match: GomafiaImportMatch.similar);

GomafiaImportOption _same(PlayerModel player) =>
    GomafiaImportOption.player(player, match: GomafiaImportMatch.sameNickname);

GomafiaImportOption _found(PlayerModel player) => GomafiaImportOption.player(player, match: GomafiaImportMatch.found);

GomafiaImportOption? _highlightedOption(GomafiaImportWizardState state) =>
    switch (state.highlighted) { final index? => state.options[index], null => null };

void main() {
  late FakePlayersRepository repository;
  late List<GomafiaImportWizardEffect> effects;

  GomafiaImportWizardBloc buildBloc(List<GomafiaNotFoundPlayerModel> players) {
    final bloc = GomafiaImportWizardBloc(players: players, playersRepository: repository);
    bloc.effectsStream.listen(effects.add);
    addTearDown(bloc.close);
    return bloc;
  }

  Future<void> settle() => pumpEventQueue();

  setUp(() {
    repository = FakePlayersRepository();
    effects = [];
  });

  group('options', () {
    test('without an exact match "New player" comes first and is highlighted, then the similar players', () {
      final state = GomafiaImportWizardState.initial([vixen]);

      expect(state.options, [_newPlayer, _similar(fox), _similar(foxOmsk)]);
      expect(_highlightedOption(state), _newPlayer);
    });

    test('a player with the same nickname comes first and is highlighted, "New player" asks for another nickname', () {
      final state = GomafiaImportWizardState.initial([
        const GomafiaNotFoundPlayerModel(
          nickname: 'Фантом',
          candidates: [
            GomafiaPlayerCandidateModel(player: phantom, isSameNickname: true),
            GomafiaPlayerCandidateModel(player: holmes),
          ],
        ),
      ]);

      expect(state.options, [_same(phantom), _similar(holmes), _takenNewPlayer]);
      expect(_highlightedOption(state), _same(phantom));
    });

    test('without candidates only "New player" is offered', () {
      final state = GomafiaImportWizardState.initial([sherlock]);

      expect(state.options, [_newPlayer]);
      expect(_highlightedOption(state), _newPlayer);
    });

    test('arrows move the highlight within the options', () async {
      final bloc = buildBloc([vixen]);

      bloc.add(const GomafiaImportWizardEventHighlightMoved(1));
      await settle();
      expect(_highlightedOption(bloc.state), _similar(fox));

      for (var i = 0; i < 5; i++) {
        bloc.add(const GomafiaImportWizardEventHighlightMoved(1));
      }
      await settle();
      expect(_highlightedOption(bloc.state), _similar(foxOmsk));

      bloc.add(const GomafiaImportWizardEventHighlightMoved(-5));
      await settle();
      expect(_highlightedOption(bloc.state), _newPlayer);
    });
  });

  group('answers', () {
    test('a player without an FSM nickname gets the GoMafia nickname and the wizard moves to the next one', () async {
      final bloc = buildBloc([vixen, sherlock]);

      bloc.add(GomafiaImportWizardEventOptionChosen(_similar(fox)));
      await settle();

      expect(repository.edited, [fox.copyWith(fsmNickaname: 'Лисица')]);
      expect(bloc.state.current, sherlock);
      expect(bloc.state.answered, 1);
      expect(bloc.state.total, 2);
      expect(bloc.state.isSaving, isFalse);
      expect(effects, isEmpty);
    });

    test('"New player" creates a player with the GoMafia nickname as both nicknames', () async {
      final bloc = buildBloc([sherlock, vixen]);

      bloc.add(const GomafiaImportWizardEventOptionChosen(_newPlayer));
      await settle();

      expect(repository.created, [const PlayerModel(nickname: 'Шерлок', fsmNickaname: 'Шерлок')]);
      expect(bloc.state.current, vixen);
      expect(bloc.state.answered, 1);
    });

    test('the answer to the last nickname finishes the wizard', () async {
      final bloc = buildBloc([sherlock]);

      bloc.add(const GomafiaImportWizardEventOptionChosen(_newPlayer));
      await settle();

      expect(effects, [isA<GomafiaImportWizardEffectFinished>()]);
      expect(bloc.state.isSaving, isTrue, reason: 'the closing wizard does not take a second answer');
    });

    blocTest<GomafiaImportWizardBloc, GomafiaImportWizardState>(
      'a failed save keeps the same nickname, the error goes to BlocObserver',
      setUp: () => repository.error = Exception('backend is down'),
      build: () => GomafiaImportWizardBloc(players: const [vixen, sherlock], playersRepository: repository),
      act: (bloc) => bloc.add(GomafiaImportWizardEventOptionChosen(_similar(fox))),
      expect: () {
        final highlighted = GomafiaImportWizardState.initial(const [vixen, sherlock]).copyWith(highlightedIndex: 1);
        return [highlighted, highlighted.copyWith(isSaving: true), highlighted];
      },
      errors: () => [isA<Exception>()],
    );

    test('a second answer while saving is ignored', () async {
      repository.pending = Completer<void>();
      final bloc = buildBloc([vixen, sherlock]);

      bloc
        ..add(GomafiaImportWizardEventOptionChosen(_similar(fox)))
        ..add(const GomafiaImportWizardEventOptionChosen(_newPlayer));
      await settle();
      repository.pending!.complete();
      await settle();

      expect(repository.edited, hasLength(1));
      expect(repository.created, isEmpty);
    });
  });

  group('FSM nickname replacement', () {
    test('a player linked to another GoMafia nickname is saved only after confirmation', () async {
      final bloc = buildBloc([vixen, sherlock]);

      bloc.add(GomafiaImportWizardEventOptionChosen(_similar(foxOmsk)));
      await settle();

      expect(effects, [
        isA<GomafiaImportWizardEffectConfirmReplace>()
            .having((effect) => effect.player, 'player', foxOmsk)
            .having((effect) => effect.nickname, 'nickname', 'Лисица'),
      ]);
      expect(repository.edited, isEmpty);
      expect(bloc.state.current, vixen);
      expect(_highlightedOption(bloc.state), _similar(foxOmsk), reason: 'stays highlighted under the dialog');

      bloc.add(const GomafiaImportWizardEventReplaceConfirmed(foxOmsk));
      await settle();

      expect(repository.edited, [foxOmsk.copyWith(fsmNickaname: 'Лисица')]);
      expect(bloc.state.current, sherlock);
    });

    test('the same FSM nickname in another case needs no confirmation', () async {
      final bloc = buildBloc([vixen, sherlock]);
      final linkedFox = fox.copyWith(fsmNickaname: 'лисица');

      bloc.add(GomafiaImportWizardEventOptionChosen(_similar(linkedFox)));
      await settle();

      expect(effects, isEmpty);
      expect(repository.edited, [fox.copyWith(fsmNickaname: 'Лисица')]);
    });

    test('a player just linked to one nickname warns about the replacement in the next ones', () async {
      final bloc = buildBloc([
        const GomafiaNotFoundPlayerModel(nickname: 'Лисица', candidates: [GomafiaPlayerCandidateModel(player: fox)]),
        const GomafiaNotFoundPlayerModel(nickname: 'Лиса_М', candidates: [GomafiaPlayerCandidateModel(player: fox)]),
      ]);

      bloc.add(GomafiaImportWizardEventOptionChosen(_similar(fox)));
      await settle();

      final linkedFox = fox.copyWith(fsmNickaname: 'Лисица');
      expect(bloc.state.current.candidates.single.player, linkedFox);

      bloc.add(GomafiaImportWizardEventOptionChosen(_similar(linkedFox)));
      await settle();

      expect(effects.single, isA<GomafiaImportWizardEffectConfirmReplace>());
      expect(repository.edited, hasLength(1));
    });
  });

  group('taken nickname', () {
    test('"New player" asks for another nickname and keeps the GoMafia one as the FSM nickname', () async {
      final bloc = buildBloc([phantomNick, sherlock]);

      bloc.add(const GomafiaImportWizardEventOptionChosen(_takenNewPlayer));
      await settle();

      expect(effects, [isA<GomafiaImportWizardEffectAskNickname>().having((e) => e.nickname, 'nickname', 'Фантом')]);
      expect(repository.created, isEmpty);

      bloc.add(const GomafiaImportWizardEventNewNicknameEntered(' Фантом_Тверь '));
      await settle();

      expect(repository.created, [const PlayerModel(nickname: 'Фантом_Тверь', fsmNickaname: 'Фантом')]);
      expect(bloc.state.current, sherlock);
    });
  });

  group('everyone as new players', () {
    test('creates the remaining players one by one and leaves the taken nicknames for a manual answer', () async {
      final bloc = buildBloc([vixen, phantomNick, sherlock]);
      final states = <GomafiaImportWizardState>[];
      final subscription = bloc.stream.listen(states.add);
      addTearDown(subscription.cancel);

      expect(bloc.state.bulkCreatableCount, 2);
      bloc.add(const GomafiaImportWizardEventCreateAllRequested());
      await settle();

      expect(repository.created, const [
        PlayerModel(nickname: 'Лисица', fsmNickaname: 'Лисица'),
        PlayerModel(nickname: 'Шерлок', fsmNickaname: 'Шерлок'),
      ]);
      expect(states.map((state) => state.answered), [0, 1, 2, 2], reason: 'each answer is saved right away');
      expect(states.first.isBulkCreating, isTrue);
      expect(bloc.state.players, [phantomNick]);
      expect(bloc.state.isBulkCreating, isFalse);
      expect(bloc.state.options.first, _same(phantom));
      expect(effects, isEmpty);
    });

    test('finishes the wizard when nothing is left', () async {
      final bloc = buildBloc([vixen, sherlock]);

      bloc.add(const GomafiaImportWizardEventCreateAllRequested());
      await settle();

      expect(repository.created, hasLength(2));
      expect(effects, [isA<GomafiaImportWizardEffectFinished>()]);
    });
  });

  group('search', () {
    test('shows the found players instead of the candidates, then "New player"', () async {
      repository.searchResults = const [holmes, holmesTver];
      final bloc = buildBloc([sherlock, vixen]);

      bloc.add(const GomafiaImportWizardEventSearchChanged(' холмс '));
      await settle();
      expect(bloc.state.isSearchMode, isTrue);
      expect(bloc.state.highlighted, isNull, reason: 'Enter does nothing until the results arrive');

      await Future<void>.delayed(PlayerAutoCompleteBloc.searchDebounce * 2);

      expect(repository.searches, ['холмс']);
      expect(bloc.state.options, [_found(holmes), _found(holmesTver), _newPlayer]);
      expect(_highlightedOption(bloc.state), _found(holmes));
    });

    test('the next nickname starts without the search', () async {
      repository.searchResults = const [holmes];
      final bloc = buildBloc([sherlock, vixen]);

      bloc.add(const GomafiaImportWizardEventSearchChanged('холмс'));
      await Future<void>.delayed(PlayerAutoCompleteBloc.searchDebounce * 2);
      bloc.add(GomafiaImportWizardEventOptionChosen(_found(holmes)));
      await settle();

      expect(repository.edited, [holmes.copyWith(fsmNickaname: 'Шерлок')]);
      expect(bloc.state.isSearchMode, isFalse);
      expect(bloc.state.options.first, _newPlayer);
    });
  });

  group('backend without similar players', () {
    test('builds the nicknames from notFound when notFoundPlayers is empty', () {
      final players =
          GomafiaNotFoundPlayerModel.listFromProto(TakeGomafiaSeatingEventOut(notFound: ['Шерлок', 'Лисица']));

      expect(players, const [
        GomafiaNotFoundPlayerModel(nickname: 'Шерлок'),
        GomafiaNotFoundPlayerModel(nickname: 'Лисица'),
      ]);
      expect(GomafiaImportWizardState.initial(players).options, [_newPlayer]);
    });

    test('takes notFoundPlayers with candidates when the backend sends them', () {
      final players = GomafiaNotFoundPlayerModel.listFromProto(
        TakeGomafiaSeatingEventOut(
          notFound: ['Фантом'],
          notFoundPlayers: [
            GomafiaNotFoundPlayer(
              nickname: 'Фантом',
              candidates: [
                GomafiaPlayerCandidate(player: phantom.toProto(), match: GomafiaPlayerCandidate_Match.sameNickname),
                GomafiaPlayerCandidate(player: holmesTver.toProto()),
              ],
            ),
          ],
        ),
      );

      expect(players, [
        const GomafiaNotFoundPlayerModel(
          nickname: 'Фантом',
          candidates: [
            GomafiaPlayerCandidateModel(player: phantom, isSameNickname: true),
            GomafiaPlayerCandidateModel(player: holmesTver),
          ],
        ),
      ]);
    });
  });
}
