@Timeout(Duration(seconds: 10))
library;

import 'package:bloc_test/bloc_test.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seating_generator_web/core/network/http_client.dart';
import 'package:seating_generator_web/feature/photo_themes/domain/photo_theme_repository.dart';
import 'package:seating_generator_web/feature/translation_control/ui/club_translation_control_bloc.dart';
import 'package:seating_generator_web/feature/translation_control/ui/club_translation_control_event.dart';
import 'package:seating_generator_web/feature/translation_control/ui/translation_content_page/translation_content_bloc.dart';
import 'package:seating_generator_web/feature/translation_control/ui/translation_content_page/translation_content_state.dart';
import 'package:seating_generator_web/feature/translation_control/ui/translation_control_bloc.dart';
import 'package:seating_generator_web/feature/translation_control/ui/translation_control_event.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pb.dart';
import 'package:seating_generator_web/shared/club/data/club_translation_repository_impl.dart';
import 'package:seating_generator_web/shared/club/domain/club_repository.dart';
import 'package:seating_generator_web/shared/translation/data/translation_repository_impl.dart';

/// Запоминает тело и адрес каждого POST-запроса, чтобы проверить, что именно уходит на сервер.
class _RecordingHttpClient extends Fake implements MyHttpClient {
  final methods = <String>[];
  final bodies = <List<int>>[];

  @override
  Future<Response> post(String method, dynamic data, int contentLength, {bool useRecoveryToken = true}) async {
    methods.add(method);
    bodies.add(await (data as Stream<List<int>>).expand((chunk) => chunk).toList());
    return Response(requestOptions: RequestOptions(path: method), data: <int>[]);
  }
}

class _UnusedClubRepository extends Fake implements ClubRepository {}

class _UnusedPhotoThemeRepository extends Fake implements PhotoThemeRepository {}

const _names = ['Белый Волк', 'Тень', 'Рыцарь', 'Ангел', 'Феникс', 'Гром', 'Вороной', 'Клинок', 'Шторм', 'Алмаз'];
final _roles = List.filled(10, PlayerRole.citizen);
final _statuses = List.filled(10, PlayerStatus.alive);
final _images = List.filled(10, '');

TranslationControlBloc _tournamentBloc(MyHttpClient client) => TranslationControlBloc(
      params: TranslationContentBlocParams(tournamentId: 7, table: 2, key: 'key'),
      repository: TranslationRepositoryImpl(client),
    );

ClubTranslationControlBloc _clubBloc(MyHttpClient client) => ClubTranslationControlBloc(
      params: ClubTranslationControlBlocParams(clubId: 5, table: 3, key: 'key'),
      repository: ClubTranslationRepositoryImpl(client),
      clubRepository: _UnusedClubRepository(),
      photoThemeRepository: _UnusedPhotoThemeRepository(),
    );

/// Проверяет, что состояние без фолов с сервера читается как «нет фолов» на всех десяти местах.
void _expectNoFouls(TranslationContentState state) {
  expect(state.fouls, isEmpty);
  expect(state.technicalFouls, isEmpty);
  for (var i = 0; i < 10; i++) {
    expect(state.foulsOf(i), 0, reason: 'fouls of seat $i');
    expect(state.hasTechnicalFoul(i), isFalse, reason: 'technical foul of seat $i');
  }
}

void main() {
  late _RecordingHttpClient client;

  setUp(() => client = _RecordingHttpClient());

  group('TranslationControlBloc fouls', () {
    List<ChangeSeatingContent> sent() => client.bodies.map(ChangeSeatingContent.fromBuffer).toList();

    blocTest<TranslationControlBloc, TranslationContentState>(
      'sends the new fouls count for the player',
      build: () => _tournamentBloc(client),
      act: (bloc) => bloc.add(const TranslationControlEvent.changeFouls(index: 3, fouls: 2)),
      expect: () => <TranslationContentState>[],
      verify: (_) {
        expect(client.methods, ['/api/changeSeatingContent?table=2&tournamentId=7&key=key']);
        expect(sent(), [ChangeSeatingContent(player: 3, fouls: 2)]);
      },
    );

    blocTest<TranslationControlBloc, TranslationContentState>(
      'sends zero fouls as an explicit value',
      build: () => _tournamentBloc(client),
      act: (bloc) => bloc.add(const TranslationControlEvent.changeFouls(index: 4, fouls: 0)),
      verify: (_) {
        final content = sent().single;
        expect(content.player, 4);
        expect(content.hasFouls(), isTrue);
        expect(content.fouls, 0);
        expect(content.hasTechnicalFoul(), isFalse);
      },
    );

    blocTest<TranslationControlBloc, TranslationContentState>(
      'sends the technical foul flag in both directions',
      build: () => _tournamentBloc(client),
      act: (bloc) async {
        bloc.add(const TranslationControlEvent.changeTechnicalFoul(index: 5, technicalFoul: true));
        await pumpEventQueue();
        bloc.add(const TranslationControlEvent.changeTechnicalFoul(index: 5, technicalFoul: false));
      },
      verify: (_) {
        final contents = sent();
        expect(contents, [
          ChangeSeatingContent(player: 5, technicalFoul: true),
          ChangeSeatingContent(player: 5, technicalFoul: false),
        ]);
        expect(contents.last.hasTechnicalFoul(), isTrue);
        expect(contents.every((c) => !c.hasFouls()), isTrue);
      },
    );

    blocTest<TranslationControlBloc, TranslationContentState>(
      'reads empty foul lists as no fouls',
      build: () => _tournamentBloc(client),
      act: (bloc) => bloc.add(
        TranslationControlEvent.stateReceived(
          event: SeatingContent(names: _names, roles: _roles, status: _statuses, images: _images),
        ),
      ),
      verify: (bloc) {
        expect(bloc.state.isNotEmpty(), isTrue);
        _expectNoFouls(bloc.state);
      },
    );

    blocTest<TranslationControlBloc, TranslationContentState>(
      'reads fouls and technical fouls by seat',
      build: () => _tournamentBloc(client),
      act: (bloc) => bloc.add(
        TranslationControlEvent.stateReceived(
          event: SeatingContent(
            names: _names,
            roles: _roles,
            status: _statuses,
            images: _images,
            fouls: [0, 1, 2, 3],
            technicalFouls: [false, true],
          ),
        ),
      ),
      verify: (bloc) {
        final state = bloc.state;
        final technicalFouls = [for (var i = 0; i < 10; i++) state.hasTechnicalFoul(i)];
        expect([for (var i = 0; i < 10; i++) state.foulsOf(i)], [0, 1, 2, 3, 0, 0, 0, 0, 0, 0]);
        expect(technicalFouls, [false, true, false, false, false, false, false, false, false, false]);
      },
    );
  });

  group('ClubTranslationControlBloc fouls', () {
    List<ChangeClubSeatingContent> sent() => client.bodies.map(ChangeClubSeatingContent.fromBuffer).toList();

    blocTest<ClubTranslationControlBloc, TranslationContentState>(
      'sends the new fouls count for the player',
      build: () => _clubBloc(client),
      act: (bloc) => bloc.add(const ClubTranslationControlEvent.changeFouls(index: 8, fouls: 3)),
      expect: () => <TranslationContentState>[],
      verify: (_) {
        expect(client.methods, ['/api/changeClubSeatingContent?clubId=5&table=3&key=key']);
        expect(sent(), [ChangeClubSeatingContent(player: 8, fouls: 3)]);
      },
    );

    blocTest<ClubTranslationControlBloc, TranslationContentState>(
      'sends zero fouls as an explicit value',
      build: () => _clubBloc(client),
      act: (bloc) => bloc.add(const ClubTranslationControlEvent.changeFouls(index: 1, fouls: 0)),
      verify: (_) {
        final content = sent().single;
        expect(content.player, 1);
        expect(content.hasFouls(), isTrue);
        expect(content.fouls, 0);
        expect(content.hasTechnicalFoul(), isFalse);
      },
    );

    blocTest<ClubTranslationControlBloc, TranslationContentState>(
      'sends the technical foul flag in both directions',
      build: () => _clubBloc(client),
      act: (bloc) async {
        bloc.add(const ClubTranslationControlEvent.changeTechnicalFoul(index: 0, technicalFoul: true));
        await pumpEventQueue();
        bloc.add(const ClubTranslationControlEvent.changeTechnicalFoul(index: 0, technicalFoul: false));
      },
      verify: (_) {
        final contents = sent();
        expect(contents, [
          ChangeClubSeatingContent(player: 0, technicalFoul: true),
          ChangeClubSeatingContent(player: 0, technicalFoul: false),
        ]);
        expect(contents.last.hasTechnicalFoul(), isTrue);
        expect(contents.every((c) => !c.hasFouls()), isTrue);
      },
    );

    blocTest<ClubTranslationControlBloc, TranslationContentState>(
      'reads empty foul lists as no fouls',
      build: () => _clubBloc(client),
      act: (bloc) => bloc.add(
        ClubTranslationControlEvent.stateReceived(
          content: ClubSeatingContent(names: _names, roles: _roles, status: _statuses, images: _images),
        ),
      ),
      verify: (bloc) {
        expect(bloc.state.isNotEmpty(), isTrue);
        _expectNoFouls(bloc.state);
      },
    );

    blocTest<ClubTranslationControlBloc, TranslationContentState>(
      'reads fouls and technical fouls by seat',
      build: () => _clubBloc(client),
      act: (bloc) => bloc.add(
        ClubTranslationControlEvent.stateReceived(
          content: ClubSeatingContent(
            names: _names,
            roles: _roles,
            status: _statuses,
            images: _images,
            fouls: [3, 0, 0, 0, 0, 0, 0, 0, 0, 1],
            technicalFouls: [true, false, false, false, false, false, false, false, false, true],
          ),
        ),
      ),
      verify: (bloc) {
        final state = bloc.state;
        expect([for (var i = 0; i < 10; i++) state.foulsOf(i)], [3, 0, 0, 0, 0, 0, 0, 0, 0, 1]);
        expect(state.hasTechnicalFoul(0), isTrue);
        expect(state.hasTechnicalFoul(1), isFalse);
        expect(state.hasTechnicalFoul(9), isTrue);
      },
    );
  });
}
