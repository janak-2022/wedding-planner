import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class DownloaderAlertWidget extends StatefulWidget {
  const DownloaderAlertWidget({
    super.key,
    required this.filePath,
    required this.fileName,
  });
  final String filePath;
  final String fileName;

  @override
  State<DownloaderAlertWidget> createState() => _DownloaderAlertWidgetState();
}

class _DownloaderAlertWidgetState extends State<DownloaderAlertWidget> {
  final downloader = DownloadService();

  @override
  void initState() {
    super.initState();
    //downloader.start(widget.filePath, filename: widget.fileName);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: downloader.progress,
      builder: (context, snapshot, _) {
        return Column(
          children: [
            Text('Downloading', style: context.textStyles.textStyle16),
          ],
        );
      },
    );
  }
}
