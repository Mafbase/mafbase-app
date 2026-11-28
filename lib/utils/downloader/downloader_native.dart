import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

Future<void> downloadFile({required Uint8List bytes, required String fileName}) async {
  final directory = await getTemporaryDirectory();
  final tempFile = File(join(directory.path, fileName));
  try {
    await tempFile.create();
    await tempFile.writeAsBytes(bytes);
    await SharePlus.instance.share(
      ShareParams(files: [XFile(tempFile.path)], sharePositionOrigin: _sharePositionOrigin()),
    );
  } finally {
    tempFile.delete();
  }
}

/// iPad requires a non-zero [sharePositionOrigin] inside the source view
/// to anchor the share popover. Repositories have no [BuildContext], so
/// anchor the popover to the center of the app's root view.
Rect? _sharePositionOrigin() {
  final views = WidgetsBinding.instance.platformDispatcher.views;
  if (views.isEmpty) return null;
  final view = views.first;
  final size = view.physicalSize / view.devicePixelRatio;
  if (size.isEmpty) return null;
  return Rect.fromCenter(center: size.center(Offset.zero), width: 1, height: 1);
}
