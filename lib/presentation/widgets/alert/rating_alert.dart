import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<bool?> showRatingAlert(BuildContext context) async {
  return await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      icon: Center(
        child: ContainerWidget(
          background: AppColors.greenPrimary,
          padding: EdgeInsets.all(10),
          child: Image.asset(AppIcons.icAppLogo, width: 50, height: 50),
        ),
      ),
      iconPadding: EdgeInsets.all(20),
      title: Text(context.strings.ratingTitle),
      titlePadding: EdgeInsets.symmetric(horizontal: 30),
      titleTextStyle: context.textStyles.textStyle18.copyWith(
        fontWeight: FontWeight.w600,
      ),
      contentPadding: EdgeInsets.zero,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: Text(
              context.strings.ratingMessage,
              style: context.textStyles.textStyle14.copyWith(
                color: AppColors.cTextLight,
              ),
            ),
          ),
          SizedBox(height: 20),
          Divider(),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => context.pop(false),
                  child: Text(context.strings.notNow),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.blueAccent,
                    padding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              SizedBox(height: 50, child: VerticalDivider()),
              Expanded(
                child: TextButton(
                  onPressed: () => context.pop(true),
                  child: Text(context.strings.submit),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.blueAccent,
                    padding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
