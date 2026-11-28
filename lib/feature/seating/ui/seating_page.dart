import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/app/router.dart';
import 'package:seating_generator_web/common/bloc_extension.dart';
import 'package:seating_generator_web/common/theme/my_theme.dart';
import 'package:seating_generator_web/common/widgets/confirm_dialog.dart';
import 'package:seating_generator_web/common/widgets/custom_button.dart';
import 'package:seating_generator_web/common/widgets/loading_overlay.dart';
import 'package:seating_generator_web/feature/seating/ui/seating_fix_dialog/seating_page_dialog.dart';
import 'package:seating_generator_web/feature/seating/ui/seating_page_bloc.dart';
import 'package:seating_generator_web/feature/seating/ui/seating_page_effect.dart';
import 'package:seating_generator_web/feature/seating/ui/seating_page_event.dart';
import 'package:seating_generator_web/feature/seating/ui/seating_page_state.dart';
import 'package:seating_generator_web/feature/seating/ui/widgets/gomafia_input_dialog.dart';
import 'package:seating_generator_web/feature/seating/ui/widgets/seating_list.dart';
import 'package:seating_generator_web/feature/seating/ui/widgets/separations_section.dart';
import 'package:seating_generator_web/feature/tournament/ui/tournament_page_bloc.dart';
import 'package:seating_generator_web/feature/tournament/ui/tournament_page_event.dart';
import 'package:seating_generator_web/utils/downloader/share_position_origin.dart';
import 'package:seating_generator_web/feature/tournament/ui/tournament_page_state.dart';
import 'package:seating_generator_web/utils.dart';
import 'package:seating_generator_web/feature/tournament/ui/widgets/tournament_menu_action.dart';
import 'package:seating_generator_web/utils/browser_url.dart';
import 'package:seating_generator_web/utils/widget_extensions.dart';

@RoutePage()
class SeatingPage extends StatefulWidget {
  final int tournamentId;

  /// 1 — сразу открыть загрузку рассадки с GoMafia, когда данные турнира загружены.
  final int? gomafia;

  const SeatingPage({
    super.key,
    @PathParam('id') required this.tournamentId,
    @QueryParam('gomafia') this.gomafia,
  });

  @override
  State<SeatingPage> createState() => _SeatingPageState();
}

class _SeatingPageState extends CustomState<SeatingPage>
    with EffectListener<SeatingPageEffect, SeatingPageState, SeatingPageBloc, SeatingPage> {
  StreamSubscription<TournamentPageState>? _gomafiaImportSubscription;

  @override
  void initState() {
    super.initState();
    if (widget.gomafia == 1) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _openGomafiaImportWhenReady());
    }
  }

  @override
  void dispose() {
    _gomafiaImportSubscription?.cancel();
    super.dispose();
  }

  void _openGomafiaImportWhenReady() {
    if (!mounted) return;
    final tournamentBloc = context.read<TournamentPageBloc>();
    bool isReady(TournamentPageState state) => state.isMyTournament && state.isBillingLoaded;

    if (isReady(tournamentBloc.state)) {
      _openGomafiaImportFromLink(tournamentBloc.state);
    } else {
      _gomafiaImportSubscription = tournamentBloc.stream.where(isReady).take(1).listen(_openGomafiaImportFromLink);
    }
  }

  void _openGomafiaImportFromLink(TournamentPageState tournamentState) {
    if (!mounted) return;
    _importFromGomafia(tournamentState);
    removeQueryParameterFromBrowserUrl(context, 'gomafia');
  }

  Future<void> _importFromGomafia(TournamentPageState tournamentState) async {
    final id = await GomafiaInputDialog.show(
      context,
      gomafiaUrl: tournamentState.gomafiaUrl,
      playersCount: tournamentState.tournamentPlayers.length,
    );
    if (id == null || !mounted) return;

    await _runGomafiaImport(id);
  }

  /// Импорт меняет участников, а у турнира ФСМ ещё и оплату, поэтому турнир перечитывается целиком — даже если
  /// со страницы рассадки уже ушли.
  Future<void> _runGomafiaImport(int gomafiaId) async {
    final tournamentBloc = context.read<TournamentPageBloc>();
    final completer = Completer();
    context.read<SeatingPageBloc>().add(
          SeatingPageEvent.autoFsmSeating(gomafiaId, completer: completer),
        );
    if (await completer.future == false || tournamentBloc.isClosed) return;

    tournamentBloc
      ..add(const TournamentPageEvent.pageOpened())
      ..add(const TournamentPageEvent.playersListOpened());
  }

  List<({VoidCallback onTap, String title})> _actions(
    TournamentPageState tournamentState,
    SeatingPageState state,
  ) {
    final locale = context.locale;
    return [
      if (tournamentState.settings.swissGames > 0)
        if (state.games.lastOrNull?.any((element) => element.gameWin != null) == true)
          (
            onTap: () => _onSwissGameCreate(state, true),
            title: locale.seatingGenerateNext,
          )
        else
          (
            onTap: () {
              ConfirmDialog.open(context, locale.seatingReplaceWarning).then((value) {
                if (value == true) _onSwissGameCreate(state, false);
              });
            },
            title: locale.seatingRegenerateCurrent,
          ),
      if (tournamentState.finalPlayers.length == 10)
        (
          onTap: () {
            ConfirmDialog.open(context, locale.seatingReplaceWarning).then((value) {
              if (value == true && mounted) {
                context.read<SeatingPageBloc>().add(const SeatingPageEvent.createFinalSeating());
              }
            });
          },
          title: locale.seatingGenerateFinal,
        ),
      (
        onTap: () {
          ConfirmDialog.open(context, locale.seatingReplaceWarning).then((value) {
            if (value == true && mounted) {
              context.read<SeatingPageBloc>().add(const SeatingPageEvent.createSeating());
            }
          });
        },
        title: locale.seatingGenerate,
      ),
      (
        onTap: () => _importFromGomafia(tournamentState),
        title: locale.seatingUploadGomafia,
      ),
      if (state.games.isNotEmpty)
        (
          onTap: () => context.router.push(EditSeatingRoute(tournamentId: widget.tournamentId)),
          title: locale.editSeatingButton,
        ),
    ];
  }

  void _onSwissGameCreate(SeatingPageState state, bool next) {
    context.read<SeatingPageBloc>().add(
          SeatingPageEvent.createSwissGame(game: state.games.length + (next ? 1 : 0)),
        );
  }

  Widget _buildDownloadMenu() {
    final locale = context.locale;
    return Builder(
      builder: (buttonContext) => PopupMenuButton<int>(
        icon: const Icon(Icons.download),
        tooltip: '',
        onSelected: (value) {
          final bloc = context.read<SeatingPageBloc>();
          final origin = sharePositionOriginOf(buttonContext);
          switch (value) {
            case 0:
              bloc.add(SeatingPageEvent.getPlayersSeating(sharePositionOrigin: origin));
            case 1:
              bloc.add(SeatingPageEvent.getTablesSeating(sharePositionOrigin: origin));
            case 2:
              bloc.add(SeatingPageEvent.getCrossStats(sharePositionOrigin: origin));
          }
        },
        itemBuilder: (_) => [
          PopupMenuItem(value: 0, child: Text(locale.seatingByPlayers)),
          PopupMenuItem(value: 1, child: Text(locale.seatingByTables)),
          PopupMenuItem(value: 2, child: Text(locale.seatingCrossStats)),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isOrganizer) {
    final theme = MyTheme.of(context);
    final locale = context.locale;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.grid_view_rounded, size: 64, color: theme.greyColor),
          const SizedBox(height: 16),
          Text(
            locale.seatingEmptyState,
            style: theme.defaultTextStyle.copyWith(color: theme.greyColor),
          ),
          if (isOrganizer) ...[
            const SizedBox(height: 24),
            CustomButton(
              text: locale.seatingGenerate,
              expand: false,
              onTap: () {
                ConfirmDialog.open(context, locale.seatingReplaceWarning).then((value) {
                  if (value == true && mounted) {
                    context.read<SeatingPageBloc>().add(const SeatingPageEvent.createSeating());
                  }
                });
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSeparationsSection(SeatingPageState state) {
    return SeparationsSection(
      pairs: state.cannotMeet,
      onAdd: () => context.read<SeatingPageBloc>().add(const SeatingPageEvent.addPair()),
      onDelete: (index) {
        context.read<SeatingPageBloc>().add(
              SeatingPageEvent.deletePair(
                first: state.cannotMeet[index].first,
                second: state.cannotMeet[index].second,
              ),
            );
      },
    );
  }

  void _showMobileActions(TournamentPageState tournamentState, SeatingPageState state) {
    final actionsList = _actions(tournamentState, state);
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (int i = 0; i < actionsList.length; i++)
                ListTile(
                  title: Text(
                    actionsList[i].title,
                    style: actionsList[i].title == context.locale.seatingGenerate
                        ? const TextStyle(fontWeight: FontWeight.bold)
                        : null,
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    actionsList[i].onTap();
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopBottomBar(TournamentPageState tournamentState, SeatingPageState state) {
    final theme = MyTheme.of(context);
    final actionsList = _actions(tournamentState, state);

    return Container(
      decoration: BoxDecoration(
        color: theme.background2,
        border: Border(
          top: BorderSide(color: theme.borderColor),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (int i = 0; i < actionsList.length; i++) ...[
                if (actionsList[i].title == context.locale.seatingGenerate)
                  CustomButton(
                    text: actionsList[i].title,
                    expand: false,
                    onTap: actionsList[i].onTap,
                  )
                else
                  TextButton(
                    onPressed: actionsList[i].onTap,
                    child: Text(actionsList[i].title),
                  ),
                if (i < actionsList.length - 1) const SizedBox(width: 8),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget? buildMobile(BuildContext context) {
    return BlocBuilder<TournamentPageBloc, TournamentPageState>(
      builder: (context, tournamentState) => Scaffold(
        appBar: AppBar(
          leading: BackButton(
            onPressed: context.backOrGoToDefault(),
          ),
          title: Text(
            tournamentState.isMyTournament ? context.locale.separateTitle : context.locale.seating,
          ),
          actions: [
            _buildDownloadMenu(),
            TournamentMenuAction(
              openDrawer: () => Scaffold.of(context).openEndDrawer(),
            ),
          ],
        ),
        floatingActionButton: tournamentState.isMyTournament
            ? BlocBuilder<SeatingPageBloc, SeatingPageState>(
                builder: (context, state) => FloatingActionButton.extended(
                  onPressed: () => _showMobileActions(tournamentState, state),
                  icon: const Icon(Icons.tune),
                  label: Text(context.locale.seatingActions),
                ),
              )
            : null,
        body: BlocBuilder<SeatingPageBloc, SeatingPageState>(
          builder: (context, state) => Stack(
            children: [
              Column(
                children: [
                  if (tournamentState.isMyTournament) _buildSeparationsSection(state),
                  Expanded(
                    child: state.games.isEmpty
                        ? _buildEmptyState(tournamentState.isMyTournament)
                        : SeatingList(models: state.games, streams: state.streams),
                  ),
                ],
              ),
              if (state.isLoading) const Positioned.fill(child: LoadingOverlayWidget()),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget buildDesktop(BuildContext context) {
    return BlocBuilder<TournamentPageBloc, TournamentPageState>(
      builder: (context, tournamentState) => Scaffold(
        appBar: AppBar(
          leading: BackButton(
            onPressed: context.backOrGoToDefault(),
          ),
          title: Text(
            tournamentState.isMyTournament ? context.locale.separateTitle : context.locale.seating,
          ),
          actions: [
            _buildDownloadMenu(),
            TournamentMenuAction(
              openDrawer: () => Scaffold.of(context).openEndDrawer(),
            ),
          ],
        ),
        body: BlocBuilder<SeatingPageBloc, SeatingPageState>(
          builder: (context, state) => Stack(
            children: [
              Column(
                children: [
                  if (tournamentState.isMyTournament) _buildSeparationsSection(state),
                  Expanded(
                    child: state.games.isEmpty
                        ? _buildEmptyState(tournamentState.isMyTournament)
                        : SeatingList(models: state.games, streams: state.streams),
                  ),
                  if (tournamentState.isMyTournament) _buildDesktopBottomBar(tournamentState, state),
                ],
              ),
              if (state.isLoading) const Positioned.fill(child: LoadingOverlayWidget()),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void registerEffectHandlers(Function<T>(EffectHandler<T> handler) on) {
    on<SeatingPageEffectFixPlayers>(_fixPlayersEffect);
  }

  Future<void> _fixPlayersEffect(SeatingPageEffectFixPlayers effect) async {
    final success = await SeatingPageDialog.show(
          context: context,
          players: effect.players,
        ) ??
        false;

    if (!mounted || !success) return;

    await _runGomafiaImport(effect.gomafiaId);
  }
}
