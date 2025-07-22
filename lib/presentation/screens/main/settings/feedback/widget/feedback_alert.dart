import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<bool?> showFeedbackSuccessAlert(BuildContext context) async {
  return await showBottomSheetDialog(
    context,
    isScrollControlled: false,
    isDraggable: false,
    child: SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30),
            Image.asset(
              AppIcons.icFeedbackHeart,
              width: 100,
              height: 100,
            ),
            SizedBox(height: 20),
            Text(
              context.strings.feedbackAlertTitle,
              style: context.textStyles.textStyle24.copyWith(
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Text(
              context.strings.feedbackAlertMessage,
              style: context.textStyles.textStyle14.copyWith(
                color: AppColors.cTextLight,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            ButtonWidget.elevated(
              text: context.strings.okay,
              autoResize: false,
              onPressed: () => context.pop(),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    ),
  );
}
