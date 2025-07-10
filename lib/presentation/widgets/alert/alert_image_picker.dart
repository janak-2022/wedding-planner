import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

enum MediaType { camera, gallery, files, none }

Future<MediaType?> showMediaPick(
  BuildContext context, {
  bool pickFile = false,
}) {
  return showCupertinoModalPopup<MediaType>(
    context: context,
    builder: (context) => CupertinoActionSheet(
      actions: [
        CupertinoActionSheetAction(
          onPressed: () => context.pop(MediaType.gallery),
          child: Text(
            context.strings.photoLibrary,
            style: context.textStyles.textStyle18,
          ),
        ),
        CupertinoActionSheetAction(
          onPressed: () => context.pop(MediaType.camera),
          child: Text(
            context.strings.takePhoto,
            style: context.textStyles.textStyle18,
          ),
        ),
        pickFile
            ? CupertinoActionSheetAction(
                onPressed: () => context.pop(MediaType.files),
                child: Text(
                  context.strings.selectDocument,
                  style: context.textStyles.textStyle18,
                ),
              )
            : SizedBox.shrink(),
      ],
      cancelButton: SizedBox(
        height: 55,
        child: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () => context.pop(MediaType.none),
          child: Text(
            context.strings.cancel,
            style: context.textStyles.textStyle18.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.cRed,
            ),
          ),
        ),
      ),
    ),
  );
}
