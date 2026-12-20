import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/common/widgets/custom_button.dart';
import 'package:seating_generator_web/common/widgets/custom_dialog.dart';
import 'package:seating_generator_web/common/widgets/player_avatar_widget.dart';
import 'package:seating_generator_web/shared/player/domain/models/player_model.dart';
import 'package:seating_generator_web/utils.dart';

/// Подтверждение замены ника ФСМ у [player] на ник GoMafia [nickname]. true — заменить.
class GomafiaFsmReplaceDialog extends StatelessWidget {
  final PlayerModel player;
  final String nickname;

  const GomafiaFsmReplaceDialog({super.key, required this.player, required this.nickname});

  static Future<bool?> show(BuildContext context, {required PlayerModel player, required String nickname}) =>
      showDialog<bool>(
        context: context,
        builder: (_) => GomafiaFsmReplaceDialog(player: player, nickname: nickname),
      );

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final locale = context.locale;
    final fsmNickname = player.fsmNickaname ?? '';

    return CustomDialog(
      child: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const SizedBox(width: 48),
                  Expanded(
                    child: Text(
                      locale.seatingFsmReplaceTitle,
                      textAlign: TextAlign.center,
                      style: theme.headerTextStyle,
                    ),
                  ),
                  const CloseButton(),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 16,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        locale.seatingFsmReplaceAbout(player.nickname),
                        textAlign: TextAlign.center,
                        style: theme.defaultTextStyle.copyWith(fontSize: 16, height: 22 / 16),
                      ),
                    ),
                    _GomafiaFsmReplaceCard(player: player, fsmNickname: fsmNickname, nickname: nickname),
                    Text(
                      locale.seatingFsmReplaceExplanation(nickname, player.nickname, fsmNickname),
                      textAlign: TextAlign.center,
                      style: theme.defaultTextStyle.copyWith(fontSize: 14, height: 20 / 14),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final buttons = [
                            CustomButton(
                              isRed: true,
                              text: locale.seatingFsmReplaceConfirm,
                              onTap: () => Navigator.pop(context, true),
                            ),
                            CustomButton(
                              text: locale.seatingFsmReplaceCancel,
                              onTap: () => Navigator.pop(context, false),
                            ),
                          ];
                          if (constraints.maxWidth < 360) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              spacing: 12,
                              children: buttons,
                            );
                          }
                          return Row(spacing: 16, children: [for (final button in buttons) Expanded(child: button)]);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GomafiaFsmReplaceCard extends StatelessWidget {
  final PlayerModel player;
  final String fsmNickname;
  final String nickname;

  const _GomafiaFsmReplaceCard({required this.player, required this.fsmNickname, required this.nickname});

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final locale = context.locale;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.background2,
        border: Border.all(color: theme.borderColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          Row(
            spacing: 12,
            children: [
              PlayerAvatarWidget(player: player, size: 40),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      player.nickname,
                      style:
                          theme.defaultTextStyle.copyWith(fontSize: 14, height: 20 / 14, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      locale.seatingFsmReplacePlayerCaption,
                      style: theme.defaultTextStyle.copyWith(fontSize: 12, height: 17 / 12, color: theme.darkGreyColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 10,
            children: [
              Expanded(
                child: _GomafiaNicknamePlate(
                  label: locale.seatingFsmReplaceCurrent,
                  nickname: fsmNickname,
                  color: theme.redColor.withValues(alpha: 0.12),
                  style: theme.defaultTextStyle.copyWith(
                    fontSize: 16,
                    color: theme.removedTextColor,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: theme.removedTextColor,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Icon(Icons.arrow_forward, color: theme.darkGreyColor),
              ),
              Expanded(
                child: _GomafiaNicknamePlate(
                  label: locale.seatingFsmReplaceNew,
                  nickname: nickname,
                  color: theme.successColor.withValues(alpha: 0.16),
                  style: theme.defaultTextStyle.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: theme.addedTextColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GomafiaNicknamePlate extends StatelessWidget {
  final String label;
  final String nickname;
  final Color color;
  final TextStyle style;

  const _GomafiaNicknamePlate({
    required this.label,
    required this.nickname,
    required this.color,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Text(label, style: theme.defaultTextStyle.copyWith(fontSize: 12, height: 17 / 12, color: theme.darkGreyColor)),
        Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
          child: Text(nickname, maxLines: 1, overflow: TextOverflow.ellipsis, style: style),
        ),
      ],
    );
  }
}
