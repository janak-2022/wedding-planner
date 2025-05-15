import 'package:flutter/material.dart';

mixin CompSizeMixin {
  Size getSize(BuildContext context) {
    return MediaQuery.sizeOf(context);
  }

  double getCompWidth(BuildContext context) {
    final deviceSize = getSize(context);
    // return min<double>(deviceSize.width, minimumWebView.width);
    return deviceSize.width;
  }

  double getCompWidthWithPaddings(BuildContext context, {double padding = 0}) {
    final deviceSize = getSize(context);
    // return min<double>(deviceSize.width, minimumWebView.width);
    return deviceSize.width - padding;
  }
}
