import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

enum ImageType { camera, gallery, remove, none }

Future<ImageType?> showImagePick(BuildContext context) {
  return showCupertinoModalPopup<ImageType>(
    context: context,
    builder: (context) => CupertinoActionSheet(
     /* title: Text(
        context.strings.selectImage,
        style: context.textStyles.textStyle14.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),*/
      actions: [
        SizedBox(
          height: 55,
          child: CupertinoActionSheetAction(
            onPressed: () => context.pop(ImageType.camera),
            child: Text(
              context.strings.camera,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 55,
          child: CupertinoActionSheetAction(
            onPressed: () => context.pop(ImageType.gallery),
            child: Text(
              context.strings.gallery,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
      cancelButton: SizedBox(
        height: 55,
        child: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () => context.pop(ImageType.none),
          child: Padding(
            padding: EdgeInsets.only(top: 3),
            child: Text(
              context.strings.cancel,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.cRed,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
