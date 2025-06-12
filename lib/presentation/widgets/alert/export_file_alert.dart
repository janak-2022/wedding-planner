import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<FileType?> showExportFileAlert(BuildContext context) {
  return showCustomDialog<FileType>(
    context,
    icon: AppIcons.icExportGuest,
    title: context.strings.exportData,
    message: context.strings.exportDataDescription,
    actions: _ExportFileAlert(),
  );
}

class _ExportFileAlert extends StatefulWidget {
  const _ExportFileAlert({super.key});

  @override
  State<_ExportFileAlert> createState() => _ExportFileAlertState();
}

class _ExportFileAlertState extends State<_ExportFileAlert> {
  final fileType = ValueNotifier<FileType>(FileType.pdf);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: fileType,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton.icon(
              onPressed: () => fileType.value = FileType.excel,
              style: TextButton.styleFrom(
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                padding: EdgeInsets.fromLTRB(0, 6, 50, 6),
              ),
              icon: CheckboxWidget(
                value: snapshot == FileType.excel,
                onChanged: (value) => fileType.value = FileType.excel,
              ),
              label: Text(
                context.strings.excel,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.cTextDark,
                ),
              ),
            ),
            TextButton.icon(
              onPressed: () => fileType.value = FileType.pdf,
              style: TextButton.styleFrom(
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                padding: EdgeInsets.fromLTRB(0, 6, 50, 6),
              ),
              icon: CheckboxWidget(
                value: snapshot == FileType.pdf,
                onChanged: (value) => fileType.value = FileType.pdf,
              ),
              label: Text(
                context.strings.pdf,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.cTextDark,
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ButtonWidget.outline(
                    text: context.strings.cancel,
                    autoResize: false,
                    onPressed: () {
                      context.pop();
                    },
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ButtonWidget.elevated(
                    text: context.strings.export,
                    autoResize: false,
                    onPressed: () {
                      context.pop(snapshot);
                    },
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
