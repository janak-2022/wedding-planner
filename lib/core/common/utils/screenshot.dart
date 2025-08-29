import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:perfect_wedding_planner/index.dart';

class Screenshot {
  Screenshot._internal();

  static final Screenshot instance = Screenshot._internal();

  Future<void> takeScreenshotAndShare(
    BuildContext context,
    GlobalKey key,
  ) async {
    try {
      final boundary = key.currentContext
          ?.findRenderObject()
          .cast<RenderRepaintBoundary>();

      if (boundary != null) {
        final image = await boundary.toImage(
          pixelRatio: MediaQuery.of(context).devicePixelRatio,
        );

        final byteData = await image.toByteData(format: ImageByteFormat.png);
        final pngBytes = byteData?.buffer.asUint8List();

        if (pngBytes != null) {
          final filePath = await getSavePath(
            'screenshot_${DateTime.now().millisecondsSinceEpoch}.png',
          );

          final file = File(filePath);
          await file.writeAsBytes(pngBytes);

          ShareHelper.instance.shareFile(context.strings.saveTheDate, filePath);
        }
      }
      ;
    } catch (e) {
      logger.fine("Error taking screenshot: $e");
    }
  }

  Future<String> getSavePath(String filename) async {
    final dir = await getApplicationDocumentsDirectory();
    return '${dir.path}/$filename';
  }
}
