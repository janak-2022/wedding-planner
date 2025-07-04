import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class EmptyPageErrorWidget extends StatelessWidget {
  const EmptyPageErrorWidget({
    super.key,
    required this.title,
    required this.message,
    this.icon,
  });

  final String title;
  final String message;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon ?? Icons.inbox,
            size: 72,
            color: AppColors.cTextLight,
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: context.textStyles.textStyle20.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.cTextDark,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            message,
            style: context.textStyles.textStyle14.copyWith(
              color: AppColors.cTextLight,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
