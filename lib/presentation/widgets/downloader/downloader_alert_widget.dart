import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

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
    downloader.start(
      widget.filePath,
      filename: widget.fileName,
      onComplete: (path) => context.pop(path),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: downloader.progress,
      builder: (context, snapshot, _) {
        int percentage = (snapshot * 100).round();

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PrimerProgressBar(
              showLegend: false,
              maxTotalValue: 100,
              barStyle: SegmentedBarStyle(
                gap: 0.1,
                size: 6,
                padding: EdgeInsets.zero,
                backgroundColor: Theme.of(
                  context,
                ).primaryColor.getColorShade(10),
              ),
              segments: [
                Segment(
                  value: percentage,
                  color: Theme.of(context).primaryColor,
                ),
                Segment(
                  value: 100 - percentage,
                  color: Theme.of(context).primaryColor.getColorShade(10),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$percentage%',
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '$percentage/100',
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
