import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class ShowMoreButtonWidget extends StatelessWidget {
  const ShowMoreButtonWidget({
    super.key,
    this.expanded = false,
    required this.onPressed,
  });

  final bool expanded;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      label: Text(
        expanded ? context.strings.showLess : context.strings.showMore,
      ),
      icon: AnimatedRotation(
        turns: expanded ? 0.5 : 0.0,
        duration: const Duration(milliseconds: 250),
        child: SvgPicture.asset(
          AppIcons.icCircleArrow,
          width: 18,
          height: 18,
          colorFilter: ColorFilter.mode(
            Theme.of(context).primaryColor,
            BlendMode.srcIn,
          ),
        ),
      ),
      style: TextButton.styleFrom(
        foregroundColor: Theme.of(context).primaryColor,
        textStyle: context.textStyles.textStyle14.copyWith(
          fontWeight: FontWeight.w600,
        ),
        iconColor: Theme.of(context).primaryColor,
        iconAlignment: IconAlignment.end,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      onPressed: onPressed,
    );
  }
}
