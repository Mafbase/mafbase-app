import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/common/bloc_extension.dart';
import 'package:seating_generator_web/common/widgets/custom_text_field.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_option.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_bloc.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_event.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_state.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/widgets/gomafia_import_option_card.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/widgets/gomafia_import_wizard_footer.dart';
import 'package:seating_generator_web/l10n/app_localizations.dart';
import 'package:seating_generator_web/utils.dart';

/// Прогресс, варианты ответа, поиск по mafbase и низ мастера. Пока идёт поиск, поле стоит над результатами.
class GomafiaImportWizardBody extends StatelessWidget {
  /// Поле переезжает между позициями одного Column: по ключу Flutter переносит его элемент, а не создаёт новый,
  /// поэтому фокус и курсор не теряются.
  static const searchFieldKey = ValueKey('gomafiaImportSearchField');

  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final bool isDesktop;
  final ValueChanged<GomafiaImportOption> onChoose;
  final VoidCallback onChooseHighlighted;

  const GomafiaImportWizardBody({
    super.key,
    required this.searchController,
    required this.searchFocusNode,
    required this.isDesktop,
    required this.onChoose,
    required this.onChooseHighlighted,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final locale = context.locale;
    final bloc = context.read<GomafiaImportWizardBloc>();
    final state = context.watch<GomafiaImportWizardBloc>().state;
    final options = state.options;
    final highlighted = state.highlighted;
    final captionStyle = theme.defaultTextStyle.copyWith(fontSize: 12, height: 17 / 12, color: theme.darkGreyColor);

    final searchField = CustomTextField(
      key: searchFieldKey,
      controller: searchController,
      focusNode: searchFocusNode,
      autofocus: isDesktop,
      icon: Icon(Icons.search, size: 20, color: theme.darkGreyColor),
      label: state.isSearchMode ? locale.seatingWizardSearchLabel : null,
      hint: locale.seatingWizardSearchHint,
      textInputAction: TextInputAction.search,
      onChanged: (text) => bloc.add(GomafiaImportWizardEventSearchChanged(text)),
      onEditingComplete: () {},
      onSubmit: (_) => onChooseHighlighted(),
    );

    final cards = [
      for (var index = 0; index < options.length; index++) ...[
        if (_caption(locale, state, options, index) case final caption?)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(caption, style: captionStyle),
          ),
        GomafiaImportOptionCard(
          option: options[index],
          nickname: state.current.nickname,
          isHighlighted: index == highlighted,
          isLoading: state.isSaving && index == highlighted,
          onTap: state.isBusy ? null : () => onChoose(options[index]),
        ),
      ],
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: state.answered / state.total,
            minHeight: 8,
            color: theme.successColor,
            backgroundColor: theme.borderColor.withValues(alpha: 0.12),
          ),
        ),
        if (state.isSearchMode) ...[
          const SizedBox(height: 12),
          searchField,
          const SizedBox(height: 4),
          if (_searchStatus(context, state) case final status?) status,
          ...cards,
        ] else ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(_about(locale, state), style: theme.defaultTextStyle.copyWith(fontSize: 16, height: 22 / 16)),
          ),
          ...cards,
          const SizedBox(height: 4),
          searchField,
        ],
        if (isDesktop) Text(locale.seatingWizardKeyboardHint, style: captionStyle),
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: GomafiaImportWizardFooter(
            answered: state.answered,
            bulkCount: state.isLast || state.bulkCreatableCount == 0 ? null : state.bulkCreatableCount,
            isBulkCreating: state.isBulkCreating,
            onCreateAll: state.isBusy ? null : () => bloc.add(const GomafiaImportWizardEventCreateAllRequested()),
          ),
        ),
      ],
    );
  }

  String _about(AppLocalizations locale, GomafiaImportWizardState state) {
    if (state.total == 1) return locale.seatingWizardAboutSingle;
    if (state.isLast) return locale.seatingWizardAboutLast;
    return locale.seatingWizardAbout(state.total);
  }

  String? _caption(
    AppLocalizations locale,
    GomafiaImportWizardState state,
    List<GomafiaImportOption> options,
    int index,
  ) {
    if (options[index] is GomafiaImportOptionNewPlayer) {
      return index > 0 || state.isSearchMode ? locale.seatingWizardOr : null;
    }
    if (index == 1 && options.first is GomafiaImportOptionNewPlayer) return locale.seatingWizardCandidatesCaption;
    return null;
  }

  Widget? _searchStatus(BuildContext context, GomafiaImportWizardState state) {
    final theme = context.theme;
    final locale = context.locale;
    final style = theme.defaultTextStyle.copyWith(fontSize: 14, color: theme.darkGreyColor);

    final results = state.searchResults;
    if (results == null) {
      return const SizedBox(
        height: 64,
        child: Center(child: SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 2))),
      );
    }
    if (state.isSearchFailed) return Text(locale.seatingWizardSearchFailed, style: style);
    if (results.isEmpty) return Text(locale.seatingWizardSearchEmpty(state.searchQuery), style: style);
    return null;
  }
}
