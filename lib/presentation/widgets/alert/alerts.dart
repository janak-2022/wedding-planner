import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<T?> _showAlert<T>({
  required BuildContext context,
  required Widget child,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: false,
    builder: (context) => child,
  );
}

Future<bool?> showConfirmationDialog(
  BuildContext context, {
  String? title,
  required String message,
  String? positiveLabel,
  String? negativeLabel,
  bool negative = true,
}) {
  return _showAlert<bool>(
    context: context,
    child: AlertDialog(
      title: Text(
        title ?? context.strings.appName,
        style: context.textStyles.textStyle20.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      content: Text(
        message,
        style: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w500,
          color: Colors.black87,
          height: 1,
        ),
      ),
      backgroundColor: Colors.white,
      titlePadding: EdgeInsets.symmetric(vertical: 16, horizontal: 22),
      contentPadding: EdgeInsets.only(left: 22, right: 22, bottom: 20),
      actionsPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      actions: <Widget>[
        ...negative
            ? [
              ButtonWidget(
                text: negativeLabel ?? context.strings.no,
                size: ButtonSize.medium,
                padding: EdgeInsets.symmetric(horizontal: 16),
                onPressed: () {
                  context.pop(false);
                },
              ),
            ]
            : [],
        ButtonWidget(
          text: positiveLabel ?? context.strings.yes,
          size: ButtonSize.medium,
          padding: EdgeInsets.symmetric(horizontal: 16),
          onPressed: () {
            context.pop(true);
          },
        ),
      ],
    ),
  );
}

Future<bool?> showLogoutDialog(BuildContext context) {
  return showConfirmationDialog(
    context,
    title: context.strings.logout,
    message: context.strings.logoutMessage,
    negativeLabel: context.strings.cancel,
    positiveLabel: context.strings.logout,
  );
}
