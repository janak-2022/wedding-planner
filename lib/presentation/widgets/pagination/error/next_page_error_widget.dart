import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class NextPageErrorWidget extends StatelessWidget {
  const NextPageErrorWidget({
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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(
            icon ?? Icons.error_outline,
            size: 24,
            color: AppColors.cTextLight,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message ?? context.strings.erNextPageError,
              style: context.textStyles.textStyle14.copyWith(
                color: AppColors.cTextLight,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: onRetry,
            child: Text(context.strings.retry),
          ),
        ],
      ),
    );
  }
}
