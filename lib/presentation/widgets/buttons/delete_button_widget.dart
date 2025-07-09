import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class DeleteButtonWidget extends StatelessWidget {
  const DeleteButtonWidget({
    super.key,
    required this.name,
    required this.onTap,
  });

  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      label: Text(name),
      icon: SvgPicture.asset(
        AppIcons.icDelete,
        width: 18,
        height: 18,
        colorFilter: ColorFilter.mode(
          AppColors.cRed,
          BlendMode.srcIn,
        ),
      ),
      style: TextButton.styleFrom(
        foregroundColor: AppColors.cRed,
        textStyle: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w500,
          height: 1.5,
        ),
        iconColor: AppColors.cRed,
      ),
      onPressed: onTap,
    );
  }
}
