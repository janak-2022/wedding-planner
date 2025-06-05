import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class TitleContainerWidget extends StatelessWidget {
  const TitleContainerWidget({
    super.key,
    required this.title,
    required this.content,
    this.onInfoTap,
  });

  final String title;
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
          SizedBox(height: 10),
          Divider(),
          SizedBox(height: 10),
          content,
        ],
      ),
    );
  }
}
