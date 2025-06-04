import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ColoredLabelWidget extends StatelessWidget {
  const ColoredLabelWidget({
    super.key,
    required this.text,
    this.backgroundColor,
    this.foregroundColor,
  });

  final String text;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      background: backgroundColor ?? Theme.of(context).primaryColor,
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
      child: Text(
        text,
        style: context.textStyles.textStyle10.copyWith(
          fontWeight: FontWeight.w500,
          color: foregroundColor ?? Colors.white,
          height: 1,
        ),
      ),
    );
  }
}
