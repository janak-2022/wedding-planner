import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class InformationMessageWidget extends StatelessWidget {
  const InformationMessageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cInfoBackground.withAlpha(26),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: TextButton.icon(
        onPressed: null,
        icon: Padding(
          padding: const EdgeInsets.only(right: 2),
          child: Icon(Icons.info, color: AppColors.cInfoBackground),
        ),
        label: Text(
          context.strings.resetPasswordInfo,
          style: context.textStyles.textStyle10.copyWith(
            fontWeight: FontWeight.w400,
            color: AppColors.cTextLight,
          ),
        ),
      ),
    );
  }
}
