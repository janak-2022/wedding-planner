import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
                onPressed: () {
                  context.pop(false);
                },
              ),
            ]
            : [],
        ButtonWidget(
          text: positiveLabel ?? context.strings.yes,
          onPressed: () {
            context.pop(true);
          },
        ),
      ],
    ),
  );
}

Future<bool?> showInformationDialog(
  BuildContext context, {
  required String title,
  required String message,
  String? positiveLabel,
  bool negative = true,
}) {
  return _showAlert<bool>(
    context: context,
    child: AlertDialog(
      icon: SvgPicture.asset(AppIcons.icInformation, width: 60, height: 60),
      iconPadding: EdgeInsets.symmetric(vertical: 16),
      title: Text(title, textAlign: TextAlign.center),
      content: Text(message, textAlign: TextAlign.center),
      backgroundColor: Colors.white,
      titlePadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.only(left: 16, top: 5, right: 16, bottom: 20),
      actionsPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      titleTextStyle: context.textStyles.textStyle22.copyWith(
        fontWeight: FontWeight.w700,
      ),
      contentTextStyle: context.textStyles.textStyle14.copyWith(
        color: AppColors.cTextLight,
      ),
      actions: <Widget>[
        ButtonWidget(
          text: positiveLabel ?? context.strings.yes,
          autoResize: false,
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

Future<bool?> showInvitationInformationDialog(
  BuildContext context, {
  required String message,
}) {
  return showInformationDialog(
    context,
    title: context.strings.information,
    message: message,
    positiveLabel: context.strings.okay,
  );
}

Future<T?> showBottomSheetDialog<T>(
  BuildContext context, {
  required Widget child,
  bool isScrollControlled = true,
  bool isDismissible = true,
  bool isDraggable = true,
}) async {
  return await showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    isDismissible: isDismissible,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(20),
        topLeft: Radius.circular(20),
      ),
    ),
    backgroundColor: Colors.white,
    builder: (BuildContext context) {
      return isDraggable
          ? Builder(
            builder: (context) {
              return DraggableScrollableSheet(
                initialChildSize: 0.7,
                minChildSize: 0.3,
                maxChildSize: 0.74,
                expand: false,
                builder: (context, _) => child,
              );
            },
          )
          : child;
    },
  );
}
