import 'golden_utils.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/app/localization_delegates.dart';
import 'package:seating_generator_web/common/theme/app_theme.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_bloc.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_effect.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_event.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_state.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/widgets/gomafia_fsm_replace_dialog.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/widgets/gomafia_import_wizard_body.dart';
import 'package:seating_generator_web/l10n/app_localizations.dart';
import 'package:seating_generator_web/shared/tournament/domain/models/gomafia_not_found_player_model.dart';

import '../feature/seating/gomafia_import_wizard_fixtures.dart';

class _MockGomafiaImportWizardBloc extends MockBloc<GomafiaImportWizardEvent, GomafiaImportWizardState>
    implements GomafiaImportWizardBloc {
  @override
  Stream<GomafiaImportWizardEffect> get effectsStream => const Stream.empty();
}

/// Ещё 16 ников, чтобы счётчики были как в макете: «игрок 1 из 17».
final _others = [for (var i = 1; i <= 16; i++) GomafiaNotFoundPlayerModel(nickname: 'Игрок $i')];

/// Как ruAppWrapper(), но без своего Navigator: showDialog открывает диалог в корневом навигаторе, и корневым должен
/// быть навигатор сценария, иначе диалог рисуется поверх всех устройств.
WidgetWrapper _wrapperWithoutNavigator() => (child) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(isMobile: false),
      locale: const Locale('ru'),
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (_, __) => Material(child: child),
    );

/// Свой Navigator у каждого сценария держит диалог и шторку внутри рамки устройства.
Widget _scenario(void Function(BuildContext context) open) => adaptiveThemedWidget(
      HeroControllerScope.none(
        child: Navigator(
          onGenerateRoute: (_) => MaterialPageRoute<void>(
            builder: (_) => Scaffold(body: _Opener(open: open)),
          ),
        ),
      ),
    );

Widget _wizardScenario(GomafiaImportWizardState state) {
  final bloc = _MockGomafiaImportWizardBloc();
  whenListen(bloc, const Stream<GomafiaImportWizardState>.empty(), initialState: state);
  addTearDown(bloc.close);

  return _scenario((context) => GomafiaImportWizard.showWithBloc(context, (_) => bloc));
}

class _Opener extends StatefulWidget {
  final void Function(BuildContext context) open;

  const _Opener({required this.open});

  @override
  State<_Opener> createState() => _OpenerState();
}

class _OpenerState extends State<_Opener> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => widget.open(context));
  }

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

Future<void> _matchGolden(
  WidgetTester tester,
  Widget scenario,
  String name, {
  String? searchText,
}) async {
  final builder = DeviceBuilder()
    ..overrideDevicesForAllScenarios(devices: appDevices)
    ..addScenario(widget: scenario, name: name);

  await tester.pumpDeviceBuilder(builder, wrapper: _wrapperWithoutNavigator());
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  if (searchText != null) {
    final fields = find.byKey(GomafiaImportWizardBody.searchFieldKey);
    for (var i = 0; i < fields.evaluate().length; i++) {
      await tester.enterText(fields.at(i), searchText);
    }
    await tester.pump(const Duration(seconds: 1));
  }
  await screenMatchesGolden(
    tester,
    goldenName('seating/$name'),
    customPump: (t) => t.pump(),
  );
}

void main() {
  setUpAll(() async {
    await loadAppFonts();
  });

  group('GomafiaImportWizard golden tests', () {
    testGoldens('first nickname: similar players, "New player" first', (tester) async {
      await _matchGolden(
        tester,
        _wizardScenario(GomafiaImportWizardState.initial([vixen, ..._others])),
        'gomafia_wizard_first',
      );
    });

    testGoldens('search in mafbase: the field above the results', (tester) async {
      await _matchGolden(
        tester,
        _wizardScenario(
          GomafiaImportWizardState(
            players: [sherlock, ..._others.skip(3)],
            total: 17,
            answered: 3,
            searchQuery: 'холмс',
            searchResults: const [holmes, holmesTver],
          ),
        ),
        'gomafia_wizard_search',
        searchText: 'холмс',
      );
    });

    testGoldens('last nickname: the same nickname exists, the player first', (tester) async {
      await _matchGolden(
        tester,
        _wizardScenario(const GomafiaImportWizardState(players: [phantomNick], total: 17, answered: 16)),
        'gomafia_wizard_last',
      );
    });

    testGoldens('confirmation of the FSM nickname replacement', (tester) async {
      await _matchGolden(
        tester,
        _scenario((context) => GomafiaFsmReplaceDialog.show(context, player: holmesTver, nickname: 'Шерлок')),
        'gomafia_fsm_replace',
      );
    });
  });
}
