import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:home_widget/home_widget.dart';
import 'package:perfect_wedding_planner/index.dart';

class WidgetService {
  const WidgetService(this._preference);

  final PreferenceManager _preference;

  static const String _appGroup = 'group.de.perfect.weddingplanner';

  // 🔹 Two Android widget class names
  static const String _androidWidgetSmall = 'CountdownWidgetSmall';
  static const String _androidWidgetMedium = 'CountdownWidgetMedium';

  // 🔹 Single iOS widget name
  static const String _iOSWidgetName = 'CountdownWidget';

  static const _channel = MethodChannel('app_group_storage');

  Future<void> init() async {
    await HomeWidget.setAppGroupId(_appGroup);
  }

  Future<void> invalidateWidget() async {
    // 🔹 Update both Android widgets + iOS widget
    await HomeWidget.updateWidget(
      iOSName: _iOSWidgetName,
      androidName: _androidWidgetSmall,
    );

    await HomeWidget.updateWidget(
      iOSName: _iOSWidgetName,
      androidName: _androidWidgetMedium,
    );
  }

  Future<void> updateDefault(Countdown? countdown) async {
    if (!await _preference.isWidgetEnabled()) {
      if (countdown != null && countdown.title.isNotEmpty) {
        await updateWidget(countdown);
        return;
      }
    }
    await invalidateWidget();
  }

  Future<void> updateWidget(Countdown countdown) async {
    try {
      logger.fine('🔄 Starting widget update...');

      final cover = await downloadThumbnail(countdown.cover);

      await HomeWidget.saveWidgetData('cover', cover);
      await HomeWidget.saveWidgetData('title', countdown.title);
      await HomeWidget.saveWidgetData('date', countdown.isoDate);

      logger.fine('💾 Data saved to widget: $cover');

      await invalidateWidget();
      await _preference.setWidgetEnabled(true);

      logger.fine('✅ Widget update completed');
    } catch (e) {
      logger.fine('❌ Error updating widget: $e');
    }
  }

  Future<String?> downloadThumbnail(String url) async {
    try {
      // 1. Download fresh image
      final cachedFile = await DefaultCacheManager().getSingleFile(url);

      // 2. Resolve app group path
      final appGroupPath = await _getAppGroupPath();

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

  Future<String?> _getAppGroupPath() async {
    try {
      if (Platform.isIOS) {
        return await _channel.invokeMethod<String>('getAppGroupPath', {
          'groupId': _appGroup,
        });
      } else if (Platform.isAndroid) {
        return await _channel.invokeMethod<String>('getAppGroupPath');
      } else {
        return null;
      }
    } catch (e) {
      logger.fine('❌ Error getting app group path: $e');
      return null;
    }
  }

  Future<void> clearCountdown() async {
    await HomeWidget.saveWidgetData('cover', null);
    await HomeWidget.saveWidgetData('title', null);
    await HomeWidget.saveWidgetData('date', null);

    // 🔹 Disable both Android widgets + iOS widget
    await HomeWidget.updateWidget(
      androidName: _androidWidgetSmall,
      iOSName: _iOSWidgetName,
    );

    await HomeWidget.updateWidget(
      androidName: _androidWidgetMedium,
      iOSName: _iOSWidgetName,
    );
  }
}
