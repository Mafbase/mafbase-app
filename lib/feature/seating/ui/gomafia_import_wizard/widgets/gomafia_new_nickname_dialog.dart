import 'package:material_ui/material_ui.dart';
import 'package:seating_generator_web/common/widgets/custom_button.dart';
import 'package:seating_generator_web/common/widgets/custom_dialog.dart';
import 'package:seating_generator_web/common/widgets/custom_text_field.dart';
import 'package:seating_generator_web/utils.dart';

/// Ник для нового игрока, когда ник GoMafia [nickname] в mafbase уже занят. Возвращает введённый ник.
class GomafiaNewNicknameDialog extends StatefulWidget {
  final String nickname;

  const GomafiaNewNicknameDialog({super.key, required this.nickname});

  static Future<String?> show(BuildContext context, {required String nickname}) => showDialog<String>(
        context: context,
        builder: (_) => GomafiaNewNicknameDialog(nickname: nickname),
      );

  @override
  State<GomafiaNewNicknameDialog> createState() => _GomafiaNewNicknameDialogState();
}

class _GomafiaNewNicknameDialogState extends State<GomafiaNewNicknameDialog> {
  late final _controller = TextEditingController.fromValue(
    TextEditingValue(
      text: widget.nickname,
      selection: TextSelection(baseOffset: 0, extentOffset: widget.nickname.length),
    ),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _nickname => _controller.text.trim();

  bool get _canCreate => _nickname.isNotEmpty && _nickname.toLowerCase() != widget.nickname.toLowerCase();

  void _submit() {
    if (_canCreate) Navigator.pop(context, _nickname);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final locale = context.locale;

    return CustomDialog(
      child: SizedBox(
        width: 400,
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
                    child:
                        Text(locale.seatingNewNicknameTitle, textAlign: TextAlign.center, style: theme.headerTextStyle),
                  ),
                  const CloseButton(),
                ],
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextField(
                      controller: _controller,
                      autofocus: true,
                      label: locale.nicknameHint,
                      textInputAction: TextInputAction.done,
                      onSubmit: (_) => _submit(),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      locale.seatingNewNicknameAbout(widget.nickname),
                      style: theme.defaultTextStyle.copyWith(fontSize: 14, height: 20 / 14, color: theme.darkGreyColor),
                    ),
                    const SizedBox(height: 20),
                    ListenableBuilder(
                      listenable: _controller,
                      builder: (context, _) => CustomButton(text: locale.create, disabled: !_canCreate, onTap: _submit),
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
