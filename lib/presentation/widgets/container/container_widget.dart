import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ContainerWidget extends StatelessWidget {
  const ContainerWidget({
    super.key,
    required this.child,
    this.background = AppColors.cToggleBackground,
    this.padding = const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    this.borderRadius = const BorderRadius.all(Radius.circular(14)),
  });

  final Widget child;
  final Color background;
  final EdgeInsets? padding;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(color: background, borderRadius: borderRadius),
      child: child,
    );
  }
}

class BorderedContainerWidget extends StatelessWidget {
  const BorderedContainerWidget({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
    this.borderRadius = const BorderRadius.all(Radius.circular(14)),
    this.background,
  });

  final Widget child;
  final EdgeInsets? padding;
  final BorderRadius borderRadius;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: background,
        border: Border.all(color: AppColors.cDivider),
        borderRadius: borderRadius,
      ),
      padding: padding,
      child: child,
    );
  }
}
