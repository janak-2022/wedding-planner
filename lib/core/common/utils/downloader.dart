import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:perfect_wedding_planner/index.dart';

class DownloadService {
  DownloadService._internal();
  static final DownloadService _instance = DownloadService._internal();
  factory DownloadService() => _instance;

  final Dio _dio = Dio();
  CancelToken? _cancelToken;
  ValueNotifier<double> progress = ValueNotifier(0);

  Future<String> getSavePath(String filename) async {
    final dir = await getApplicationDocumentsDirectory();
    return '${dir.path}/$filename';
  }

  void start(
    String url, {
    String? filename,
    void Function(String path)? onComplete,
  }) async {
    _cancelToken = CancelToken();
    final name = filename ?? url.split('/').last;
    final savePath = await getSavePath(name);

    try {
      await _dio.download(
        url,
        savePath,
        cancelToken: _cancelToken,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            progress.value = received / total;
            logger.fine('Completed: ${progress.value}%');
          }
        },
        options: Options(responseType: ResponseType.bytes),
      );
      logger.fine('✅ Download complete: $savePath');
      onComplete?.call(savePath);
    } on DioException catch (e) {
      if (CancelToken.isCancel(e)) {
        logger.fine('🚫 Download canceled');
      } else {
        logger.fine('❌ Download failed: $e');
      }
    } catch (e) {
      logger.fine('🚨 Unexpected error: $e');
    }
  }

  void pause() => cancel();

  void resume(String url, {String? filename}) {
    start(url, filename: filename);
  }

  void cancel() {
    _cancelToken?.cancel();
  }
}
