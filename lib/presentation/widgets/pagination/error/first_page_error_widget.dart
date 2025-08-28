import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class FirstPageErrorWidget extends StatelessWidget {
  const FirstPageErrorWidget({
    super.key,
    this.message,
    required this.onRetry,
    this.icon,
  });

  final String? message;
  final VoidCallback onRetry;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon ?? Icons.cloud_off, size: 72, color: AppColors.cTextLight),
          const SizedBox(height: 24),
          Text(
            message ?? context.strings.erFirstPageError,
            style: context.textStyles.textStyle14.copyWith(
              color: AppColors.cTextLight,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: onRetry,
            child: Text(context.strings.retry),
            style: TextButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 16),
            ),
          ),
        ],
      ),
    );
  }
}
