import 'package:flutter/material.dart';

Future<T?> showBottomSheetDialog<T>(
  BuildContext context, {
  required Widget child,
  bool isScrollControlled = true,
  bool isDismissible = true,
  bool isDraggable = true,
  double initialChildSize = 0.7,
}) async {
  return await showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    isDismissible: isDismissible,
    useSafeArea: true,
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
                  initialChildSize: initialChildSize,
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
