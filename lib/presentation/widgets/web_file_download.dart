import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/core/theme/app_colors.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';

// Web-only import
import 'dart:html' as html if (dart.library.html) 'dart:html';

class WebFileDownload {
  /// Download file on web platform
  static void downloadFile({
    required Uint8List bytes,
    required String fileName,
    String? mimeType,
  }) {
    if (!PlatformUtils.isWeb) {
      if (kDebugMode) {
        print('File download is only supported on web platform');
      }
      return;
    }
    
    try {
      // Create blob and download link for web
      if (kIsWeb) {
        final blob = html.Blob([bytes], mimeType ?? 'application/octet-stream');
        final url = html.Url.createObjectUrlFromBlob(blob);
        
        final anchor = html.AnchorElement(href: url)
          ..setAttribute('download', fileName)
          ..click();
        
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error downloading file: $e');
      }
    }
  }
  
  /// Download text content as file
  static void downloadTextFile({
    required String content,
    required String fileName,
  }) {
    final bytes = Uint8List.fromList(utf8.encode(content));
    downloadFile(
      bytes: bytes,
      fileName: fileName,
      mimeType: 'text/plain',
    );
  }
  
  /// Download JSON data as file
  static void downloadJsonFile({
    required Map<String, dynamic> data,
    required String fileName,
  }) {
    final jsonString = const JsonEncoder.withIndent('  ').convert(data);
    downloadTextFile(
      content: jsonString,
      fileName: fileName.endsWith('.json') ? fileName : '$fileName.json',
    );
  }
  
  /// Download CSV data as file
  static void downloadCsvFile({
    required List<List<String>> data,
    required String fileName,
  }) {
    final csvContent = data.map((row) => row.join(',')).join('\n');
    downloadTextFile(
      content: csvContent,
      fileName: fileName.endsWith('.csv') ? fileName : '$fileName.csv',
    );
  }
}

class WebFileDownloadButton extends StatelessWidget {
  final String fileName;
  final Uint8List? bytes;
  final String? content;
  final Map<String, dynamic>? jsonData;
  final List<List<String>>? csvData;
  final String? buttonText;
  final IconData? icon;
  final VoidCallback? onPressed;
  
  const WebFileDownloadButton({
    Key? key,
    required this.fileName,
    this.bytes,
    this.content,
    this.jsonData,
    this.csvData,
    this.buttonText,
    this.icon,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!PlatformUtils.isWeb) {
      return const SizedBox.shrink();
    }
    
    return ElevatedButton.icon(
      onPressed: () {
        onPressed?.call();
        _handleDownload();
      },
      icon: Icon(icon ?? Icons.download),
      label: Text(buttonText ?? 'Download'),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
  
  void _handleDownload() {
    if (bytes != null) {
      WebFileDownload.downloadFile(
        bytes: bytes!,
        fileName: fileName,
      );
    } else if (content != null) {
      WebFileDownload.downloadTextFile(
        content: content!,
        fileName: fileName,
      );
    } else if (jsonData != null) {
      WebFileDownload.downloadJsonFile(
        data: jsonData!,
        fileName: fileName,
      );
    } else if (csvData != null) {
      WebFileDownload.downloadCsvFile(
        data: csvData!,
        fileName: fileName,
      );
    }
  }
}