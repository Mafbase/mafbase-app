import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/common/theme/my_theme.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool disabled;
  final bool isRed;
  final bool minimize;
  final bool expand;
  final bool isLoading;

  /// Светлая кнопка для бокового меню турнира: обычная сливается с его тёмным фоном.
  final bool isInverted;

  /// Контурная кнопка без заливки для второстепенного действия.
  final bool isOutlined;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isRed = false,
    this.disabled = false,
    this.minimize = false,
    this.expand = true,
    this.isLoading = false,
    this.isInverted = false,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = MyTheme.of(context);

    final enabled = !disabled && !isLoading;
    final Color? textColor;
    if (isInverted) {
      textColor = enabled ? theme.darkBlueColor : theme.sidebarSectionTitleColor;
    } else if (isOutlined) {
      textColor = enabled ? theme.textColor : theme.darkGreyColor;
    } else {
      textColor = null;
    }
    final textWidget = Text(
      text,
      style: theme.btnTextStyle.copyWith(fontSize: minimize ? 15 : 18, color: textColor),
      textAlign: TextAlign.center,
    );
    final content = isLoading
        ? Stack(
            alignment: Alignment.center,
            children: [
              textWidget,
              SizedBox(
                width: minimize ? 16 : 20,
                height: minimize ? 16 : 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: isOutlined ? textColor : theme.btnTextStyle.color,
                ),
              ),
            ],
          )
        : textWidget;

    return ElevatedButton(
      style: ButtonStyle(
        minimumSize: WidgetStatePropertyAll(Size(0, minimize ? 40 : 48)),
        padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: minimize ? 20 : 32)),
        shape: const WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8)))),
        side: isOutlined ? WidgetStatePropertyAll(BorderSide(color: theme.greyColor)) : null,
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (isOutlined) {
            return states.contains(WidgetState.pressed) ? theme.hoverColor : Colors.transparent;
          }
          if (isInverted) {
            if (states.contains(WidgetState.disabled)) return theme.sidebarActiveItemBgColor;
            return states.contains(WidgetState.pressed)
                ? theme.btnTextColor.withValues(alpha: 0.7)
                : theme.btnTextColor;
          }
          if (states.contains(WidgetState.disabled)) {
            return theme.buttonDisabledColor;
          }
          if (states.contains(WidgetState.pressed)) {
            return isRed ? theme.btnRedColor1 : theme.btnColor1;
          }

          return isRed ? theme.btnRedColor : theme.darkBlueColor;
        }),
      ),
      onPressed: enabled ? onTap : null,
      child: expand ? Center(child: content) : content,
    );
  }
}
