import 'dart:typed_data';
import 'dart:ui' show Rect;
import 'package:web/web.dart' as web;

Future<void> downloadFile({
  required Uint8List bytes,
  required String fileName,
  Rect? sharePositionOrigin,
}) async =>
    web.HTMLAnchorElement()
      ..href = Uri.dataFromBytes(bytes).toString()
      ..download = fileName
      ..click();
