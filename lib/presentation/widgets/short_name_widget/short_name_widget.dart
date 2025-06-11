import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ShortNameWidget extends StatelessWidget {
  const ShortNameWidget({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      width: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        name.getShortName(),
        style: context.textStyles.textStyle10.copyWith(
          fontWeight: FontWeight.w500,
          height: 1,
        ),
      ),
    );
  }
}
