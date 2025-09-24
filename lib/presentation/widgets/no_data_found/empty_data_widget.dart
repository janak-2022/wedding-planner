import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class EmptyDataMessage extends StatelessWidget {
  const EmptyDataMessage({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Text(
          message ?? context.strings.noDataAvailable,
          style: context.textStyles.textStyle14.copyWith(
            color: AppColors.cTextLight,
          ),
        ),
      ),
    );
  }
}
