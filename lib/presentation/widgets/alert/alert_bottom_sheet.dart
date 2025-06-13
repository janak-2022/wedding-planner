import 'package:flutter/material.dart';

Future<T?> showFixedHeightBottomSheetDialog<T>(
  BuildContext context, {
  required Widget child,
  bool isDismissible = true,
  bool isDraggable = true,
  double fixedHeight = 400,
}) async {
  return await showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    isDismissible: isDismissible,
    backgroundColor: Colors.white,
    useRootNavigator: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
    ),
    builder: (context) {
      final bottomInset = MediaQuery.of(context).viewInsets.bottom;

      return Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: SizedBox(
          height: fixedHeight,
          child: isDraggable
              ? DraggableScrollableSheet(
                  initialChildSize: 1.0,
                  minChildSize: 1.0,
                  maxChildSize: 1.0,
                  expand: true,
                  builder: (context, controller) => child,
                )
              : child,
        ),
      );
    },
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
    useRootNavigator: true,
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
