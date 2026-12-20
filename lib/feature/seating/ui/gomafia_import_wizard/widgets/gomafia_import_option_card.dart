import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/common/widgets/player_avatar_widget.dart';
import 'package:seating_generator_web/feature/seating/ui/gomafia_import_wizard/gomafia_import_option.dart';
import 'package:seating_generator_web/utils.dart';

/// Карточка варианта ответа для ника [nickname]: нажатие сразу отвечает на вопрос.
class GomafiaImportOptionCard extends StatelessWidget {
  final GomafiaImportOption option;
  final String nickname;
  final bool isHighlighted;

  /// Ответ этой карточкой сейчас сохраняется.
  final bool isLoading;

  /// null — идёт сохранение, отвечать нельзя.
  final VoidCallback? onTap;

  const GomafiaImportOptionCard({
    super.key,
    required this.option,
    required this.nickname,
    required this.isHighlighted,
    this.isLoading = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final locale = context.locale;

    final Widget leading;
    final String title;
    final String hint;
    var isWarning = false;
    switch (option) {
      case GomafiaImportOptionNewPlayer(:final isNicknameTaken):
        leading = Icon(Icons.person_add_outlined, color: theme.darkGreyColor);
        title = locale.seatingWizardNewPlayer;
        hint = isNicknameTaken
            ? locale.seatingWizardNewPlayerTakenHint(nickname)
            : locale.seatingWizardNewPlayerHint(nickname);
      case GomafiaImportOptionPlayer(:final player, :final match):
        leading = PlayerAvatarWidget(player: player, size: 40);
        title = player.nickname;
        final replacedFsmNickname = player.fsmNicknameReplacedBy(nickname);
        isWarning = replacedFsmNickname != null;
        hint = replacedFsmNickname != null
            ? locale.seatingWizardReplaceHint(replacedFsmNickname, nickname)
            : switch (match) {
                GomafiaImportMatch.sameNickname => locale.seatingWizardSameNicknameHint,
                GomafiaImportMatch.similar => locale.seatingWizardSimilarHint,
                GomafiaImportMatch.found => locale.seatingWizardNoFsmHint,
              };
    }
    final hintStyle = theme.defaultTextStyle.copyWith(fontSize: 12, height: 17 / 12, color: theme.darkGreyColor);

    return Material(
      color: theme.background2,
      shape: RoundedRectangleBorder(
        side: isHighlighted ? BorderSide(color: theme.darkGreyColor, width: 2) : BorderSide(color: theme.borderColor),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 64),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                leading,
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style:
                            theme.defaultTextStyle.copyWith(fontSize: 14, height: 20 / 14, fontWeight: FontWeight.w600),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (isWarning) ...[
                            Padding(
                              padding: const EdgeInsets.only(top: 1),
                              child: Icon(Icons.warning_amber_rounded, size: 14, color: theme.statusBillingColor),
                            ),
                            const SizedBox(width: 4),
                          ],
                          Expanded(child: Text(hint, style: hintStyle)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                if (isLoading)
                  const SizedBox.square(
                    dimension: 24,
                    child: Padding(padding: EdgeInsets.all(2), child: CircularProgressIndicator(strokeWidth: 2)),
                  )
                else
                  Icon(Icons.chevron_right, color: theme.hintColor),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
