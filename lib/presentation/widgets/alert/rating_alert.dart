import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<void> rateTheApp(BuildContext context) async {
  if (prod && kReleaseMode) {
    final result = await _showRatingAlert(context);
    if (result ?? false) {
      if (await InAppReview.instance.isAvailable()) {
        await InAppReview.instance.requestReview();
      } else {
        await InAppReview.instance.openStoreListing(
          appStoreId: '6749756843',
        );
      }
    }
  } else {
    final message = Platform.isAndroid
        ? context.strings.storeBuildRequiredAndroid
        : context.strings.storeBuildRequiredIOS;

    message.showToast();
  }
}

Future<bool?> _showRatingAlert(BuildContext context) async {
  return await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      icon: Center(
        child: ContainerWidget(
          background: AppColors.greenPrimary,
          padding: const EdgeInsets.all(10),
          child: Image.asset(AppIcons.icAppLogo, width: 50, height: 50),
        ),
      ),
      iconPadding: const EdgeInsets.all(20),
      title: Text(
        context.strings.ratingTitle,
        textAlign: TextAlign.center,
        style: context.textStyles.textStyle18.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      titlePadding: const EdgeInsets.symmetric(horizontal: 30),
      contentPadding: EdgeInsets.zero,
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                context.strings.ratingMessage,
                style: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextLight,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            const Divider(height: 1),
            IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => context.pop(false),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(10),
                          ),
                        ),
                      ),
                      child: Text(context.strings.notNow),
                    ),
                  ),
                  const VerticalDivider(width: 1),
                  Expanded(
                    child: TextButton(
                      onPressed: () => context.pop(true),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(10),
                          ),
                        ),
                      ),
                      child: Text(context.strings.submit),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
