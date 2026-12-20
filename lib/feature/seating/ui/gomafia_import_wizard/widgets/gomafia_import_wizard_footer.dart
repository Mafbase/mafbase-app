import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/utils.dart';

/// Сколько ответов уже сохранено и кнопка «— новыми» для оставшихся ников.
class GomafiaImportWizardFooter extends StatelessWidget {
  final int answered;

  /// Сколько игроков создаст кнопка; null — кнопки нет.
  final int? bulkCount;
  final bool isBulkCreating;

  /// null — кнопка заблокирована.
  final VoidCallback? onCreateAll;

  const GomafiaImportWizardFooter({
    super.key,
    required this.answered,
    required this.bulkCount,
    required this.isBulkCreating,
    required this.onCreateAll,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final locale = context.locale;
    final bulkCount = this.bulkCount;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: Row(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.check_rounded, size: 16, color: theme.successColor),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    answered == 0 ? locale.seatingWizardSavedHint : locale.seatingWizardSavedCount(answered),
                    style: theme.defaultTextStyle.copyWith(fontSize: 12, height: 17 / 12, color: theme.darkGreyColor),
                  ),
                ),
              ],
            ),
          ),
          if (bulkCount != null) ...[
            const SizedBox(width: 16),
            OutlinedButton(
              onPressed: onCreateAll,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 44),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                side: BorderSide(color: theme.greyColor),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isBulkCreating) ...[
                    const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    answered == 0
                        ? locale.seatingWizardCreateAll(bulkCount)
                        : locale.seatingWizardCreateRest(bulkCount),
                    style: theme.defaultTextStyle,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
