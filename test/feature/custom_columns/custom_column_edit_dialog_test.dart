@Timeout(Duration(seconds: 10))
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/app/di/dependency_scope.dart';
import 'package:seating_generator_web/app/localization_delegates.dart';
import 'package:seating_generator_web/common/theme/app_theme.dart';
import 'package:seating_generator_web/feature/custom_columns/domain/repository/custom_columns_repository.dart';
import 'package:seating_generator_web/feature/custom_columns/domain/models/custom_column_model.dart';
import 'package:seating_generator_web/feature/custom_columns/domain/models/formula_validation_result.dart';
import 'package:seating_generator_web/feature/custom_columns/ui/widgets/custom_column_edit_dialog.dart';
import 'package:seating_generator_web/l10n/app_localizations.dart';

class _FakeCustomColumnsRepository implements CustomColumnsRepository {
  @override
  Future<FormulaValidationResult> validateFormula({required int clubId, required String formula}) async =>
      const FormulaValidationResult(valid: true);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<void> _pumpDialog(WidgetTester tester, {CustomColumnModel? column}) async {
  await tester.pumpWidget(
    DependencyScopeWidget(
      scope: DependencyScope(overrides: {CustomColumnsRepository: _FakeCustomColumnsRepository()}),
      child: MaterialApp(
        theme: AppTheme.light(isMobile: false),
        locale: const Locale('ru'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: CustomColumnEditDialog(clubId: 8, column: column)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// Первое поле — название столбца, второе — формула.
TextEditingController _formula(WidgetTester tester) =>
    tester.widget<EditableText>(find.byType(EditableText).last).controller;

Future<void> _tapChip(WidgetTester tester, String label) async {
  final chip = find.widgetWithText(ActionChip, label);
  await tester.ensureVisible(chip);
  await tester.pumpAndSettle();
  await tester.tap(chip);
  // Проверка формулы запускается через 500 мс после изменения.
  await tester.pump(const Duration(milliseconds: 600));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('variable is inserted when the formula field was never focused', (tester) async {
    await _pumpDialog(tester);
    expect(_formula(tester).selection.isValid, isFalse);

    await _tapChip(tester, 'score');

    expect(tester.takeException(), isNull);
    expect(_formula(tester).text, 'score');
    expect(_formula(tester).selection, const TextSelection.collapsed(offset: 5));
  });

  testWidgets('variable goes to the end of an existing formula without focus', (tester) async {
    await _pumpDialog(tester, column: const CustomColumnModel(id: 1, title: 'Сумма', formula: 'wins + '));

    await _tapChip(tester, 'score');

    expect(tester.takeException(), isNull);
    expect(_formula(tester).text, 'wins + score');
  });

  testWidgets('variable replaces the selection when there is one', (tester) async {
    await _pumpDialog(tester, column: const CustomColumnModel(id: 1, title: 'Сумма', formula: 'wins + ci'));
    _formula(tester).selection = const TextSelection(baseOffset: 0, extentOffset: 4);

    await _tapChip(tester, 'score');

    expect(_formula(tester).text, 'score + ci');
    expect(_formula(tester).selection, const TextSelection.collapsed(offset: 5));
  });
}
