import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/common/theme/my_theme.dart';
import 'package:seating_generator_web/feature/translation_control/ui/translation_content_page/translation_content_state.dart';
import 'package:seating_generator_web/feature/translation_control/ui/widgets/translation_control_card_divider.dart';
import 'package:seating_generator_web/utils.dart';

/// Строка фолов в карточке игрока: три отметки фолов и переключатель технического фола.
class TranslationControlFoulsRow extends StatelessWidget {
  final int fouls;
  final bool technicalFoul;
  final ValueChanged<int> onFoulsChanged;
  final ValueChanged<bool> onTechnicalFoulChanged;

  const TranslationControlFoulsRow({
    super.key,
    required this.fouls,
    required this.technicalFoul,
    required this.onFoulsChanged,
    required this.onTechnicalFoulChanged,
  });

  /// Нажатие на последнюю набранную отметку снимает один фол, на любую другую — ставит столько фолов, каков её номер.
  int _foulsAfterTap(int mark) => mark == fouls ? mark - 1 : mark;

  @override
  Widget build(BuildContext context) {
    final theme = MyTheme.of(context);
    final locale = context.locale;

    return Row(
      children: [
        Flexible(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              locale.translationControlFouls,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.defaultTextStyle.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: theme.darkGreyColor,
              ),
            ),
          ),
        ),
        for (var mark = 1; mark <= maxPlayerFouls; mark++)
          _FoulMark(
            isFilled: mark <= fouls,
            tooltip: mark == fouls ? locale.translationControlFoulRemove : locale.translationControlFoulSet(mark),
            theme: theme,
            onTap: () => onFoulsChanged(_foulsAfterTap(mark)),
          ),
        const TranslationControlCardDivider(),
        _TechnicalFoulToggle(
          isActive: technicalFoul,
          theme: theme,
          onTap: () => onTechnicalFoulChanged(!technicalFoul),
        ),
      ],
    );
  }
}

const _tapTargetSize = 44.0;
const _duration = Duration(milliseconds: 150);

class _FoulMark extends StatelessWidget {
  final bool isFilled;
  final String tooltip;
  final MyTheme theme;
  final VoidCallback onTap;

  const _FoulMark({
    required this.isFilled,
    required this.tooltip,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        selected: isFilled,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: _tapTargetSize,
            child: Center(
              child: AnimatedContainer(
                duration: _duration,
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isFilled ? theme.foulColor : Colors.transparent,
                  border: Border.all(color: isFilled ? theme.foulColor : theme.borderColor, width: 1.5),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TechnicalFoulToggle extends StatelessWidget {
  final bool isActive;
  final MyTheme theme;
  final VoidCallback onTap;

  const _TechnicalFoulToggle({
    required this.isActive,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: context.locale.translationControlTechnicalFoul,
      child: Semantics(
        button: true,
        toggled: isActive,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: _tapTargetSize,
            child: Center(
              child: AnimatedContainer(
                duration: _duration,
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive ? theme.technicalFoulColor : Colors.transparent,
                  border: Border.all(color: isActive ? theme.technicalFoulColor : theme.borderColor, width: 1.5),
                ),
                child: Text(
                  context.locale.translationControlTechnicalFoulShort,
                  style: theme.defaultTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    height: 1,
                    color: isActive ? Colors.white : theme.darkGreyColor,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
