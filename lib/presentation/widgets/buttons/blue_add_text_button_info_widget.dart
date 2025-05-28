import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/core/index.dart';

class BlueAddTextButtonInfoWidget extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const BlueAddTextButtonInfoWidget({
    super.key,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.cTextBlue,
        padding: EdgeInsets.symmetric(horizontal: 6),
        textStyle: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.cTextBlue,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add, color: AppColors.cTextBlue),
          const SizedBox(width: 6),
          Text(text),
          const SizedBox(width: 6),
          Icon(Icons.info_outline_rounded, color: AppColors.cTextBlue),
        ],
      ),
    );
  }
}
