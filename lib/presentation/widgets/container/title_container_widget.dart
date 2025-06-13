import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class TitleContainerWidget extends StatelessWidget {
  const TitleContainerWidget({
    super.key,
    required this.title,
    this.subTitle = '',
    required this.content,
    this.onInfoTap,
  });

  final String title;
  final String subTitle;
  final Widget content;
  final VoidCallback? onInfoTap;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      background: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                title,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 4),
              onInfoTap != null
                  ? InfoIconWidget(size: 16, onTap: () => onInfoTap?.call())
                  : SizedBox.shrink(),
            ],
          ),
          subTitle.isNotEmpty
              ? Text(
                  subTitle,
                  style: context.textStyles.textStyle12.copyWith(
                    color: AppColors.cTextLight,
                  ),
                )
              : SizedBox.shrink(),
          SizedBox(height: 10),
          Divider(),
          SizedBox(height: 10),
          content,
        ],
      ),
    );
  }
}
