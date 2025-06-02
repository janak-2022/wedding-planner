import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

enum ImageType { camera, gallery, files, none }

Future<ImageType?> showImagePick(BuildContext context) {
  return showCupertinoModalPopup<ImageType>(
    context: context,
    builder: (context) => CupertinoActionSheet(
      actions: [
        CupertinoActionSheetAction(
          onPressed: () => context.pop(ImageType.gallery),
          child: Text(
            context.strings.photoLibrary,
            style: context.textStyles.textStyle18.copyWith(),
          ),
        ),
        CupertinoActionSheetAction(
          onPressed: () => context.pop(ImageType.camera),
          child: Text(
            context.strings.takePhoto,
            style: context.textStyles.textStyle18.copyWith(),
          ),
        ),
      ],
      cancelButton: SizedBox(
        height: 55,
        child: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () => context.pop(ImageType.none),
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
