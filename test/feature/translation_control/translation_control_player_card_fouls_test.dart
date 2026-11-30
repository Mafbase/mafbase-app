import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/app/localization_delegates.dart';
import 'package:seating_generator_web/common/theme/app_theme.dart';
import 'package:seating_generator_web/common/theme/my_theme.dart';
import 'package:seating_generator_web/feature/translation_control/ui/widgets/translation_control_fouls_row.dart';
import 'package:seating_generator_web/feature/translation_control/ui/widgets/translation_control_player_card.dart';
import 'package:seating_generator_web/l10n/app_localizations.dart';
import 'package:seating_generator_web/seating-generator-proto/mafia.pbenum.dart';

final _theme = AppTheme.light(isMobile: false);
final _myTheme = _theme.extension<MyTheme>()!;

/// Карточка с фолами, которые меняются по нажатию, как после ответа сервера.
class _CardHost extends StatefulWidget {
  final int initialFouls;
  final bool initialTechnicalFoul;
  final PlayerStatus status;
  final List<int> foulChanges;
  final List<bool> technicalFoulChanges;

  const _CardHost({
    required this.foulChanges,
    required this.technicalFoulChanges,
    this.initialFouls = 0,
    this.initialTechnicalFoul = false,
    this.status = PlayerStatus.alive,
  });

  @override
  State<_CardHost> createState() => _CardHostState();
}

class _CardHostState extends State<_CardHost> {
  late int _fouls = widget.initialFouls;
  late bool _technicalFoul = widget.initialTechnicalFoul;

  @override
  Widget build(BuildContext context) => TranslationControlPlayerCard(
        index: 3,
        nickname: 'Константин Константинопольский',
        imageUrl: '',
        role: PlayerRole.citizen,
        status: widget.status,
        fouls: _fouls,
        technicalFoul: _technicalFoul,
        onRoleChanged: (_) {},
        onStatusChanged: (_) {},
        onFoulsChanged: (fouls) {
          widget.foulChanges.add(fouls);
          setState(() => _fouls = fouls);
        },
        onTechnicalFoulChanged: (technicalFoul) {
          widget.technicalFoulChanges.add(technicalFoul);
          setState(() => _technicalFoul = technicalFoul);
        },
        onPlayerSwap: () {},
      );
}

Future<void> _pumpCard(
  WidgetTester tester, {
  required List<int> foulChanges,
  List<bool>? technicalFoulChanges,
  int fouls = 0,
  bool technicalFoul = false,
  PlayerStatus status = PlayerStatus.alive,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: _theme,
      locale: const Locale('ru'),
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: ListView(
          children: [
            _CardHost(
              foulChanges: foulChanges,
              technicalFoulChanges: technicalFoulChanges ?? [],
              initialFouls: fouls,
              initialTechnicalFoul: technicalFoul,
              status: status,
            ),
          ],
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// Нажимаемые элементы строки фолов: три отметки фолов и переключатель технического фола.
Finder get _foulsRowTargets =>
    find.descendant(of: find.byType(TranslationControlFoulsRow), matching: find.byType(InkWell));

Finder _mark(int number) => _foulsRowTargets.at(number - 1);

Finder get _technicalFoulToggle => _foulsRowTargets.at(3);

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// Сколько кругов в строке фолов закрашено цветом [color].
int _circlesFilledWith(WidgetTester tester, Color color) => tester
    .widgetList<AnimatedContainer>(
      find.descendant(of: find.byType(TranslationControlFoulsRow), matching: find.byType(AnimatedContainer)),
    )
    .where((c) => (c.decoration as BoxDecoration?)?.color == color)
    .length;

void main() {
  group('TranslationControlPlayerCard fouls', () {
    for (final count in [1, 2, 3]) {
      testWidgets('tapping mark $count sets $count fouls', (tester) async {
        final changes = <int>[];
        await _pumpCard(tester, foulChanges: changes);

        await _tap(tester, _mark(count));

        expect(changes, [count]);
        expect(_circlesFilledWith(tester, _myTheme.foulColor), count);
      });
    }

    testWidgets('tapping the last filled mark removes one foul down to zero', (tester) async {
      final changes = <int>[];
      await _pumpCard(tester, foulChanges: changes, fouls: 3);
      expect(_circlesFilledWith(tester, _myTheme.foulColor), 3);

      await _tap(tester, _mark(3));
      await _tap(tester, _mark(2));
      await _tap(tester, _mark(1));

      expect(changes, [2, 1, 0]);
      expect(_circlesFilledWith(tester, _myTheme.foulColor), 0);
    });

    testWidgets('tapping a filled mark before the last one sets its number', (tester) async {
      final changes = <int>[];
      await _pumpCard(tester, foulChanges: changes, fouls: 3);

      await _tap(tester, _mark(1));

      expect(changes, [1]);
    });

    testWidgets('marks and toggle show tooltips like statuses', (tester) async {
      await _pumpCard(tester, foulChanges: [], fouls: 2);

      expect(find.byTooltip('1 фол'), findsOneWidget);
      expect(find.byTooltip('Снять фол'), findsOneWidget);
      expect(find.byTooltip('3 фола'), findsOneWidget);
      expect(find.byTooltip('Технический фол'), findsOneWidget);
      expect(find.text('Фолы'), findsOneWidget);
    });

    testWidgets('technical foul toggle switches the flag', (tester) async {
      final changes = <bool>[];
      await _pumpCard(tester, foulChanges: [], technicalFoulChanges: changes);
      expect(_circlesFilledWith(tester, _myTheme.technicalFoulColor), 0);

      await _tap(tester, _technicalFoulToggle);
      expect(_circlesFilledWith(tester, _myTheme.technicalFoulColor), 1);

      await _tap(tester, _technicalFoulToggle);

      expect(changes, [true, false]);
      expect(_circlesFilledWith(tester, _myTheme.technicalFoulColor), 0);
    });

    testWidgets('fouls row stays available for an eliminated player', (tester) async {
      final fouls = <int>[];
      final technicalFouls = <bool>[];
      await _pumpCard(
        tester,
        foulChanges: fouls,
        technicalFoulChanges: technicalFouls,
        status: PlayerStatus.killed,
      );

      await _tap(tester, _mark(2));
      await _tap(tester, _technicalFoulToggle);

      expect(fouls, [2]);
      expect(technicalFouls, [true]);
    });

    testWidgets('every mark and the toggle have a tap target of at least 44 px', (tester) async {
      await _pumpCard(tester, foulChanges: []);

      expect(_foulsRowTargets, findsNWidgets(4));
      for (var i = 0; i < 4; i++) {
        final size = tester.getSize(_foulsRowTargets.at(i));
        expect(size.width, greaterThanOrEqualTo(44), reason: 'target $i width');
        expect(size.height, greaterThanOrEqualTo(44), reason: 'target $i height');
      }
    });

    testWidgets('card fits a 375 px wide screen without overflow', (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await _pumpCard(tester, foulChanges: [], fouls: 3, technicalFoul: true);

      expect(tester.takeException(), isNull);
      final card = tester.getRect(find.byType(TranslationControlPlayerCard));
      final row = tester.getRect(find.byType(TranslationControlFoulsRow));
      expect(card.right, lessThanOrEqualTo(375));
      expect(row.right, lessThanOrEqualTo(card.right));
      expect(tester.getRect(_technicalFoulToggle).right, lessThanOrEqualTo(row.right));
    });
  });
}
