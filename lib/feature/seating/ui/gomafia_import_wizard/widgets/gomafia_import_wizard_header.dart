import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/utils.dart';

/// Шапка мастера: какой по счёту ник, вопрос «кто это?» и крестик. Закрыть мастер можно на любом нике — ответы уже
/// сохранены.
class GomafiaImportWizardHeader extends StatelessWidget {
  final String nickname;
  final int number;
  final int total;

  const GomafiaImportWizardHeader({
    super.key,
    required this.nickname,
    required this.number,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final locale = context.locale;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  locale.seatingWizardCaption(number, total),
                  style: theme.defaultTextStyle.copyWith(fontSize: 12, color: theme.darkGreyColor),
                ),
                const SizedBox(height: 4),
                Text(locale.seatingWizardTitle(nickname), style: theme.headerTextStyle),
              ],
            ),
          ),
        ),
        const CloseButton(),
      ],
    );
  }
}
