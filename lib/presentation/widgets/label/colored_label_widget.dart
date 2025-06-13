import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ColoredLabelWidget extends StatelessWidget {
  const ColoredLabelWidget({
    super.key,
    required this.text,
    this.background,
    this.foreground,
  });

  final String text;
  final Color? background;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      background: background ?? Theme.of(context).primaryColor,
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
      child: Text(
        text,
        style: context.textStyles.textStyle10.copyWith(
          fontWeight: FontWeight.w500,
          color: foreground ?? Colors.white,
          height: 1,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
