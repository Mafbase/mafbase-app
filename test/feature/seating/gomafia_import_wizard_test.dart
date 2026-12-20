@Timeout(Duration(seconds: 30))
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/app/localization_delegates.dart';
import 'package:seating_generator_web/common/theme/app_theme.dart';
import 'package:seating_generator_web/common/widgets/player_autocomplete/player_autocomplete_bloc.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_bloc.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/widgets/gomafia_import_wizard_body.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/widgets/gomafia_new_nickname_dialog.dart';
import 'package:seating_generator_web/l10n/app_localizations.dart';
import 'package:seating_generator_web/shared/player/domain/models/player_model.dart';
import 'package:seating_generator_web/shared/tournament/domain/models/gomafia_not_found_player_model.dart';

import 'gomafia_import_wizard_fixtures.dart';

const _desktop = Size(1280, 900);
const _phone = Size(390, 844);
const _keyboardHint = 'Enter — выбрать выделенный вариант · ↑ ↓ — переключить';

class _Harness {
  final FakePlayersRepository repository = FakePlayersRepository();
  late Future<bool?> result;

  Future<void> open(
    WidgetTester tester,
    List<GomafiaNotFoundPlayerModel> players, {
    Size size = _desktop,
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(isMobile: size.width < 1050),
        locale: const Locale('ru'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: TextButton(
                onPressed: () => result = GomafiaImportWizard.showWithBloc(
                  context,
                  (_) => GomafiaImportWizardBloc(players: players, playersRepository: repository),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }
}

Finder get _searchField => find.byKey(GomafiaImportWizardBody.searchFieldKey);

Finder get _searchEditable => find.descendant(of: _searchField, matching: find.byType(EditableText));

void main() {
  late _Harness harness;

  setUp(() => harness = _Harness());

  testWidgets('desktop: a dialog with the first nickname, "New player" first and the keyboard hint', (tester) async {
    await harness.open(tester, [vixen, sherlock]);

    expect(find.byType(Dialog), findsOneWidget);
    expect(find.text('Загрузка рассадки с GoMafia · игрок 1 из 2'), findsOneWidget);
    expect(find.text('Лисица — кто это?'), findsOneWidget);
    expect(
      find.text('Этого ника с GoMafia нет в mafbase. Выберите, кто это, — когда разберём всех 2, рассадка загрузится.'),
      findsOneWidget,
    );
    expect(find.text('Создадим в mafbase игрока «Лисица»'), findsOneWidget);
    expect(find.text('Возможно, это один из них:'), findsOneWidget);
    expect(find.text('Сейчас связан с «lis_omsk» на GoMafia — заменим на «Лисица»'), findsOneWidget);
    expect(find.text(_keyboardHint), findsOneWidget);
    expect(find.text('Каждый ответ сохраняется сразу — можно закрыть и продолжить позже'), findsOneWidget);
    expect(find.text('Всех 2 — новыми'), findsOneWidget);
    expect(tester.getTopLeft(find.text('Новый игрок')).dy, lessThan(tester.getTopLeft(find.text('Лиса')).dy));
  });

  testWidgets('typing lifts the search field above the results without losing focus, Enter picks the highlighted one',
      (tester) async {
    harness.repository.searchResults = const [holmes, holmesTver];
    await harness.open(tester, [sherlock, vixen]);

    final editableState = tester.state<EditableTextState>(_searchEditable);
    expect(editableState.widget.focusNode.hasFocus, isTrue, reason: 'autofocus on desktop');
    expect(tester.getTopLeft(_searchField).dy, greaterThan(tester.getTopLeft(find.text('Новый игрок')).dy));

    tester.testTextInput.enterText('холмс');
    await tester.pump();
    await tester.pump(PlayerAutoCompleteBloc.searchDebounce * 2);
    await tester.pumpAndSettle();

    expect(tester.state<EditableTextState>(_searchEditable), same(editableState));
    expect(editableState.widget.focusNode.hasFocus, isTrue);
    expect(editableState.textEditingValue.selection, const TextSelection.collapsed(offset: 5));
    expect(find.text('Найти в mafbase'), findsOneWidget);
    expect(tester.getTopLeft(_searchField).dy, lessThan(tester.getTopLeft(find.text('Холмс')).dy));
    expect(tester.getTopLeft(find.text('Холмс_Тверь')).dy, lessThan(tester.getTopLeft(find.text('Новый игрок')).dy));
    expect(find.text('Ник ФСМ не указан'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();

    expect(harness.repository.edited, [holmes.copyWith(fsmNickaname: 'Шерлок')]);
    expect(find.text('Лисица — кто это?'), findsOneWidget);
    expect(find.text('Загрузка рассадки с GoMafia · игрок 2 из 2'), findsOneWidget);
    expect(find.text('1 ответ сохранён'), findsOneWidget);
    expect(editableState.textEditingValue.text, isEmpty);
    expect(editableState.widget.focusNode.hasFocus, isTrue);
  });

  testWidgets('a player with another FSM nickname: "Cancel" stays on the nickname, "Replace" saves and moves on',
      (tester) async {
    await harness.open(tester, [vixen, sherlock]);

    await tester.tap(find.text('Лис_Омск'));
    await tester.pumpAndSettle();

    expect(find.text('Заменить ник ФСМ?'), findsOneWidget);
    expect(find.text('Лис_Омск уже связан с другим ником на GoMafia.'), findsOneWidget);
    expect(find.text('lis_omsk'), findsOneWidget);
    expect(find.text('Лисица'), findsOneWidget);

    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();

    expect(find.text('Заменить ник ФСМ?'), findsNothing);
    expect(find.text('Лисица — кто это?'), findsOneWidget);
    expect(harness.repository.edited, isEmpty);

    await tester.tap(find.text('Лис_Омск'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Заменить'));
    await tester.pumpAndSettle();

    expect(harness.repository.edited, [foxOmsk.copyWith(fsmNickaname: 'Лисица')]);
    expect(find.text('Шерлок — кто это?'), findsOneWidget);
    expect(find.text('Последний ник — после ответа сразу загрузим рассадку.'), findsOneWidget);
    expect(find.textContaining('— новыми'), findsNothing, reason: 'no bulk action on the last nickname');
  });

  testWidgets('a taken nickname asks for another one with the GoMafia nickname selected', (tester) async {
    await harness.open(tester, [phantomNick, sherlock]);

    expect(find.text('Ник «Фантом» уже занят — введёте другой'), findsOneWidget);
    expect(tester.getTopLeft(find.text('Фантом')).dy, lessThan(tester.getTopLeft(find.text('Новый игрок')).dy));

    await tester.tap(find.text('Новый игрок'));
    await tester.pumpAndSettle();

    final dialogField = find.descendant(of: find.byType(GomafiaNewNicknameDialog), matching: find.byType(EditableText));
    expect(find.text('Ник нового игрока'), findsOneWidget);
    expect(
      tester.widget<EditableText>(dialogField).controller.selection,
      const TextSelection(baseOffset: 0, extentOffset: 6),
    );

    await tester.enterText(dialogField, 'Фантом_Тверь');
    await tester.pump();
    await tester.tap(find.text('Создать'));
    await tester.pumpAndSettle();

    expect(harness.repository.created, const [PlayerModel(nickname: 'Фантом_Тверь', fsmNickaname: 'Фантом')]);
    expect(find.text('Шерлок — кто это?'), findsOneWidget);
  });

  testWidgets('the last answer closes the wizard with success', (tester) async {
    await harness.open(tester, [sherlock]);

    expect(
      find.text('Этого ника с GoMafia нет в mafbase. Выберите, кто это, — после ответа загрузим рассадку.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Новый игрок'));
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsNothing);
    expect(await harness.result, isTrue);
  });

  testWidgets('closing keeps the saved answers and reports no success', (tester) async {
    await harness.open(tester, [vixen, sherlock]);

    await tester.tap(find.text('Лиса'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(CloseButton));
    await tester.pumpAndSettle();

    expect(harness.repository.edited, [fox.copyWith(fsmNickaname: 'Лисица')]);
    expect(await harness.result, isNull);
  });

  testWidgets('phone: a bottom sheet without the keyboard hint, everyone else as new players', (tester) async {
    await harness.open(tester, [vixen, phantomNick, sherlock], size: _phone);

    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(Dialog), findsNothing);
    expect(find.text(_keyboardHint), findsNothing);
    expect(tester.state<EditableTextState>(_searchEditable).widget.focusNode.hasFocus, isFalse);

    await tester.ensureVisible(find.text('Всех 2 — новыми'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Всех 2 — новыми'));
    await tester.pumpAndSettle();

    expect(harness.repository.created.map((player) => player.nickname), ['Лисица', 'Шерлок']);
    expect(find.text('Фантом — кто это?'), findsOneWidget);
    expect(find.text('2 ответа сохранены'), findsOneWidget);
    expect(find.textContaining('— новыми'), findsNothing);
  });
}
