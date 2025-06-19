import 'package:flutter/material.dart';
import 'package:showcaseview/showcaseview.dart';

enum PagePosition {
  first,
  last,
  none;

  T whenOr<T>({
    T Function()? first,
    T Function()? last,
    T Function()? none,
    required T Function() orElse,
  }) {
    switch (this) {
      case PagePosition.first:
        return first?.call() ?? orElse();
      case PagePosition.last:
        return last?.call() ?? orElse();
      case PagePosition.none:
        return none?.call() ?? orElse();
    }
  }
}

class ShowCaseController {
  final List<GlobalKey> steps;
  final BuildContext context;

  ShowCaseController({required this.steps, required this.context});

  PagePosition getPosition(GlobalKey key) {
    final index = steps.indexOf(key);

    if (index == 0) {
      return PagePosition.first;
    } else if (index == steps.length - 1) {
      return PagePosition.last;
    } else {
      return PagePosition.none;
    }
  }

  void start() {
    if (steps.isNotEmpty) {
      ShowCaseWidget.of(context).startShowCase(steps);
    }
  }

  void next() {
    ShowCaseWidget.of(context).next();
  }

  void previous() {
    ShowCaseWidget.of(context).previous();
  }

  void dismiss() {
    ShowCaseWidget.of(context).dismiss();
  }

  void dispose() {}
}
