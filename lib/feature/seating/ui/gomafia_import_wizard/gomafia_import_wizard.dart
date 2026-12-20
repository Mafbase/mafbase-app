import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/app/di/dependency_scope.dart';
import 'package:seating_generator_web/common/bloc_extension.dart';
import 'package:seating_generator_web/common/widgets/custom_dialog.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_option.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_bloc.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_effect.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_event.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_wizard_state.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/widgets/gomafia_fsm_replace_dialog.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/widgets/gomafia_import_wizard_body.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/widgets/gomafia_import_wizard_header.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/widgets/gomafia_new_nickname_dialog.dart';
import 'package:seating_generator_web/shared/player/data/players_repository_dependency.dart';
import 'package:seating_generator_web/shared/tournament/domain/models/gomafia_not_found_player_model.dart';
import 'package:seating_generator_web/utils.dart';
import 'package:seating_generator_web/utils/widget_extensions.dart';

/// Мастер «<ник> — кто это?» после загрузки рассадки с GoMafia: по одному спрашивает про ники, которых нет в mafbase.
/// На десктопе — диалог, на телефоне — нижняя шторка.
class GomafiaImportWizard extends StatefulWidget {
  final bool isSheet;

  const GomafiaImportWizard._({required this.isSheet});

  /// true — все ники разобраны, рассадку можно загрузить снова.
  static Future<bool> show(BuildContext context, {required List<GomafiaNotFoundPlayerModel> players}) async {
    final repository = DependencyScope.of(context).playersRepository;
    final result = await showWithBloc(
      context,
      (_) => GomafiaImportWizardBloc(players: players, playersRepository: repository),
    );
    return result ?? false;
  }

  /// Блок создаётся вместе с мастером и закрывается вместе с ним.
  @visibleForTesting
  static Future<bool?> showWithBloc(
    BuildContext context,
    GomafiaImportWizardBloc Function(BuildContext context) createBloc,
  ) {
    if (context.isMobile) {
      return showModalBottomSheet<bool>(
        context: context,
        useRootNavigator: true,
        isScrollControlled: true,
        useSafeArea: true,
        constraints: const BoxConstraints(maxWidth: 640),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        builder: (_) => BlocProvider(create: createBloc, child: const GomafiaImportWizard._(isSheet: true)),
      );
    }
    return showDialog<bool>(
      context: context,
      builder: (_) => BlocProvider(create: createBloc, child: const GomafiaImportWizard._(isSheet: false)),
    );
  }

  @override
  State<GomafiaImportWizard> createState() => _GomafiaImportWizardState();
}

class _GomafiaImportWizardState extends State<GomafiaImportWizard>
    with
        EffectListener<GomafiaImportWizardEffect, GomafiaImportWizardState, GomafiaImportWizardBloc,
            GomafiaImportWizard> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();

  /// Enter может прийти и как нажатие клавиши, и как действие поля ввода: второй диалог поверх первого не нужен.
  var _isDialogOpen = false;

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  GomafiaImportWizardBloc get _bloc => context.read<GomafiaImportWizardBloc>();

  void _choose(GomafiaImportOption option) => _bloc.add(GomafiaImportWizardEventOptionChosen(option));

  void _chooseHighlighted() {
    final state = _bloc.state;
    final highlighted = state.highlighted;
    if (_isDialogOpen || highlighted == null) return;
    _choose(state.options[highlighted]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final (nickname, number, total) = context.select(
      (GomafiaImportWizardBloc bloc) => (bloc.state.current.nickname, bloc.state.answered + 1, bloc.state.total),
    );

    final content = BlocListener<GomafiaImportWizardBloc, GomafiaImportWizardState>(
      listenWhen: (previous, current) => previous.current.nickname != current.current.nickname,
      listener: (_, __) => _searchController.clear(),
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
              _bloc.add(const GomafiaImportWizardEventHighlightMoved(-1)),
          const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
              _bloc.add(const GomafiaImportWizardEventHighlightMoved(1)),
          const SingleActivator(LogicalKeyboardKey.enter): _chooseHighlighted,
          const SingleActivator(LogicalKeyboardKey.numpadEnter): _chooseHighlighted,
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 12, 24),
          child: DefaultTextStyle.merge(
            style: theme.defaultTextStyle.copyWith(height: 1.4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GomafiaImportWizardHeader(nickname: nickname, number: number, total: total),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: GomafiaImportWizardBody(
                    searchController: _searchController,
                    searchFocusNode: _searchFocusNode,
                    isDesktop: !widget.isSheet,
                    onChoose: _choose,
                    onChooseHighlighted: _chooseHighlighted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (widget.isSheet) {
      return Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: SafeArea(top: false, child: content),
      );
    }
    return CustomDialog(child: SizedBox(width: 600, child: content));
  }

  @override
  void registerEffectHandlers(Function<T>(EffectHandler<T> handler) on) {
    on<GomafiaImportWizardEffectConfirmReplace>(_confirmReplace);
    on<GomafiaImportWizardEffectAskNickname>(_askNickname);
    on<GomafiaImportWizardEffectFinished>(_finish);
  }

  Future<void> _confirmReplace(GomafiaImportWizardEffectConfirmReplace effect) => _openDialog(() async {
        final isConfirmed = await GomafiaFsmReplaceDialog.show(
          context,
          player: effect.player,
          nickname: effect.nickname,
        );
        if (isConfirmed == true && mounted) _bloc.add(GomafiaImportWizardEventReplaceConfirmed(effect.player));
      });

  Future<void> _askNickname(GomafiaImportWizardEffectAskNickname effect) => _openDialog(() async {
        final nickname = await GomafiaNewNicknameDialog.show(context, nickname: effect.nickname);
        if (nickname != null && mounted) _bloc.add(GomafiaImportWizardEventNewNicknameEntered(nickname));
      });

  Future<void> _openDialog(Future<void> Function() open) async {
    if (_isDialogOpen) return;
    _isDialogOpen = true;
    try {
      await open();
    } finally {
      _isDialogOpen = false;
    }
  }

  void _finish(GomafiaImportWizardEffectFinished effect) => Navigator.pop(context, true);
}
