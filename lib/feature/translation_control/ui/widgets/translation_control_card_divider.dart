import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/common/theme/my_theme.dart';

/// Вертикальный разделитель групп внутри карточки игрока на странице управления трансляцией.
class TranslationControlCardDivider extends StatelessWidget {
  const TranslationControlCardDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 28,
      color: MyTheme.of(context).borderColor,
      margin: const EdgeInsets.symmetric(horizontal: 8),
    );
  }
}
