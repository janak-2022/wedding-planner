import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:home_widget/home_widget.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeWidgetService {
  static const String _appGroup = 'group.de.perfect.weddingplanner';
  static const String _androidWidgetName = 'CountdownWidget';
  static const String _iOSWidgetName = 'CountdownWidget';
  static const _channel = MethodChannel('app_group_storage');

  Future<void> init() async {
    await HomeWidget.setAppGroupId(_appGroup);
  }

  Future<void> updateCountdown({required Countdown countdown}) async {
    try {
      logger.fine('🔄 Starting widget update...${countdown.cover}');

      final cover = await downloadThumbnail(countdown.cover);

      await HomeWidget.saveWidgetData('cover', cover);
      await HomeWidget.saveWidgetData('title', countdown.title);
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

  Future<String?> downloadThumbnail(String url) async {
    try {
      // 1. Download fresh image
      final cachedFile = await DefaultCacheManager().getSingleFile(url);

      // 2. Get App Group path
      final appGroupPath = await _channel.invokeMethod<String>(
        'getAppGroupPath',
        {'groupId': _appGroup},
      );
      if (appGroupPath == null) return null;

      // 3. Output file path
      final outputFile = File('$appGroupPath/widget_cover.jpg');

      // 4. Compress & resize
      await FlutterImageCompress.compressAndGetFile(
        cachedFile.path,
        outputFile.path,
        minWidth: 340,
        minHeight: 160,
        quality: 100,
        format: CompressFormat.jpeg,
      );

      return 'widget_cover.jpg';
    } catch (e) {
      logger.fine('❌ Error creating home widget thumbnail: $e');
      return null;
    }
  }

  Future<void> disableCountdown() async {
    await HomeWidget.saveWidgetData<bool>('countdown_enabled', false);
    await HomeWidget.updateWidget(
      androidName: _androidWidgetName,
      iOSName: _iOSWidgetName,
    );
  }
}
