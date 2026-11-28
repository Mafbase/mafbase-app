import 'package:flutter/widgets.dart';

/// Прямоугольник виджета в глобальных координатах.
///
/// Используется как `sharePositionOrigin` для окна «Поделиться» на iPad,
/// чтобы popover был привязан к нажатой кнопке.
Rect? sharePositionOriginOf(BuildContext context) {
  final renderObject = context.findRenderObject();
  if (renderObject is! RenderBox || !renderObject.hasSize) {
    return null;
  }
  return renderObject.localToGlobal(Offset.zero) & renderObject.size;
}
