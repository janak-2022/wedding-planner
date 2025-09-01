import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:home_widget/home_widget.dart';
import 'package:path_provider/path_provider.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeWidgetService {
  static const String _appGroup = 'group.de.perfect.weddingplanner';
  static const String _androidWidgetName = 'CountdownWidget';
  static const String _iOSWidgetName = 'CountdownWidget';

  Future<void> init() async {
    await HomeWidget.setAppGroupId(_appGroup);
  }

  Future<void> updateCountdown({required Countdown countdown}) async {
    try {
      logger.fine('🔄 Starting widget update...');

      final cover = await _downloadAndSaveImage(countdown.cover);

      await HomeWidget.saveWidgetData('title', countdown.title);
      await HomeWidget.saveWidgetData('cover', cover);
      await HomeWidget.saveWidgetData('date', countdown.isoDate);

      logger.fine('💾 Data saved to widget');

      await HomeWidget.updateWidget(
        iOSName: _iOSWidgetName,
        androidName: _androidWidgetName,
      );

      logger.fine('✅ Widget update completed');
    } catch (e) {
      logger.fine('❌ Error updating widget: $e');
    }
  }

  Future<String?> _downloadAndSaveImage(String url) async {
    try {
      final res = await Dio().get<List<int>>(
        url,
        options: Options(responseType: ResponseType.bytes),
      );

      if (res.statusCode == 200 && res.data != null) {
        final directory = await getApplicationCacheDirectory();
        final file = File('${directory.path}/widget_image.jpg');
        await file.writeAsBytes(res.data!);
        return file.path;
      }
    } catch (_) {}
    return null;
  }

  Future<void> disableCountdown() async {
    await HomeWidget.saveWidgetData<bool>('countdown_enabled', false);
    await HomeWidget.updateWidget(
      androidName: _androidWidgetName,
      iOSName: _iOSWidgetName,
    );
  }
}
