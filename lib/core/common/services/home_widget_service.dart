import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:home_widget/home_widget.dart';
import 'package:path_provider/path_provider.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeWidgetService {
  static const String _appGroup = 'group.de.perfect.weddingplanner'; // FIX THIS
  static const String _androidProvider = 'HomeScreenWidgetProvider';
  static const String _iOSProvider = 'HomeScreenWidgetProvider';

  Future<void> init() async {
    await HomeWidget.setAppGroupId(_appGroup);
  }

  Future<void> updateCountdown({required Countdown countdown}) async {
    try {
      print('🔄 Starting widget update...');

      // Download and save the image
      // final imagePath = await _downloadAndSaveImage(
      //   "https://openxcell-development-public.s3.ap-south-1.amazonaws.com/wedding-planner%2Fbackend%2Fuploads%2Fgalleries%2F1752736924737-105804a83714b199be7e810e7900b57a39fc1beb%20%282%29.jpg",
      // );

      final localImagePath = await _downloadAndSaveImage(
        "https://openxcell-development-public.s3.ap-south-1.amazonaws.com/wedding-planner%2Fbackend%2Fuploads%2Fgalleries%2F1752736924737-105804a83714b199be7e810e7900b57a39fc1beb%20%282%29.jpg",
      );
      // Save data to widget
      await HomeWidget.saveWidgetData('title', countdown.title);
      await HomeWidget.saveWidgetData('cover', localImagePath);
      await HomeWidget.saveWidgetData('date', countdown.isoDate);
      await HomeWidget.saveWidgetData('countdown_enabled', true);

      print('💾 Data saved to widget');

      // Update widget
      await HomeWidget.updateWidget(
        name: 'CountdownWidget', // Should match your widget kind
        iOSName: _iOSProvider,
        androidName: _androidProvider,
      );

      print('✅ Widget update completed');
    } catch (e) {
      print('❌ Error updating widget: $e');
    }
  }

  Future<String?> _downloadAndSaveImage(String imageUrl) async {
    try {
      print('🌐 Downloading image from: $imageUrl');

      final response = await Dio().get<List<int>>(
        imageUrl,
        options: Options(responseType: ResponseType.bytes),
      );

      if (response.statusCode == 200 && response.data != null) {
        // Get app group directory for shared access
        final directory = await getApplicationDocumentsDirectory();
        final fileName = 'widget_image.jpg';
        final filePath = '${directory.path}/$fileName';

        // Save file
        final file = File(filePath);
        await file.writeAsBytes(response.data!);

        print('💾 Image saved to: $filePath');
        return filePath;
      }
    } catch (e) {
      print('❌ Error downloading image: $e');
    }
    return null;
  }

  Future<void> disableCountdown() async {
    await HomeWidget.saveWidgetData<bool>('countdown_enabled', false);
    await HomeWidget.updateWidget(
      name: 'CountdownWidget',
      androidName: _androidProvider,
      iOSName: _iOSProvider,
    );
  }
}
