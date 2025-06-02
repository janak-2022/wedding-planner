import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ShortNameWidget extends StatelessWidget {
  const ShortNameWidget(this.backgroundColor, this.title);
  final String title;
  final Color backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      width: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        title,
        style: context.textStyles.textStyle8.copyWith(
          fontWeight: FontWeight.w500,
          height: 1,
        ),
      ),
    );
  }
}
