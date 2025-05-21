import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/core/index.dart';

class TextButtonWidget extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const TextButtonWidget({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        minimumSize: Size.zero,
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.greenPrimary,
        ),
      ),
    );
  }
}
