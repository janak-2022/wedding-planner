import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ContainerWidget extends StatelessWidget {
  const ContainerWidget({
    super.key,
    required this.child,
    this.background = AppColors.cToggleBackground,
    this.padding = const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
  });

  final Widget child;
  final Color background;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }
}
