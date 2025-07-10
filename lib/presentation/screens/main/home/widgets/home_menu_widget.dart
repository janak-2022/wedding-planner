import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeMenuWidget extends StatelessWidget {
  const HomeMenuWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      background: Colors.white,
      padding: EdgeInsets.zero,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.menu,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _MenuItem(
                  icon: AppIcons.icChecklistInactive,
                  label: context.strings.checklist,
                  background: AppColors.greenPrimary,
                ),
                _MenuItem(
                  icon: AppIcons.icGuestsInactive,
                  label: context.strings.guest,
                  background: AppColors.bluePrimary,
                ),
                _MenuItem(
                  icon: AppIcons.icBudgetInactive,
                  label: context.strings.budget,
                  background: AppColors.pinkPrimary,
                ),
                _MenuItem(
                  icon: AppIcons.icSupplierInactive,
                  label: context.strings.supplier,
                  background: AppColors.orangePrimary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String icon;
  final String label;
  final Color background;

  const _MenuItem({
    Key? key,
    required this.icon,
    required this.label,
    required this.background,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ContainerWidget(
          background: background,
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          borderRadius: BorderRadius.circular(60),
          child: SizedBox(
            width: 30,
            height: 30,
            child: SvgPicture.asset(
              icon,
              colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcATop),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: context.textStyles.textStyle12.copyWith(
            color: AppColors.cTextDark,
          ),
        ),
      ],
    );
  }
}
