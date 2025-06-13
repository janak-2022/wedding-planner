import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class TutorialContentWidget extends StatelessWidget {
  const TutorialContentWidget({
    super.key,
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8),
          Text(
            description,
            style: context.textStyles.textStyle12.copyWith(
              color: AppColors.cTextLight,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              context.strings.next,
              style: TextStyle(
                color: AppColors.bluePrimarySwatch,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
