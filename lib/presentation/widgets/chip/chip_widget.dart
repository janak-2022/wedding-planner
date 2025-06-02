import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ChipWidget extends StatelessWidget {
  const ChipWidget(this.title, this.backgroundColor, this.foregroundColor);

  final String title;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: context.textStyles.textStyle14.copyWith(
          fontWeight: FontWeight.w500,
          color: foregroundColor,
          height: 1,
        ),
      ),
    );
  }
}
