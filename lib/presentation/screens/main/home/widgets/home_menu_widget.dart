import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _MenuItem(
                    icon: AppIcons.icChecklistInactive,
                    label: context.strings.checklist,
                    background: AppColors.greenPrimary,
                    onTap: () {
                      context.read<ThemeCubit>().changeTheme(ThemeType.green);
                      ChecklistRoute().go(context);
                    },
                  ),
                  _MenuItem(
                    icon: AppIcons.icGuestsInactive,
                    label: context.strings.guest,
                    background: AppColors.bluePrimary,
                    onTap: () {
                      context.read<ThemeCubit>().changeTheme(ThemeType.blue);
                      GuestsRoute().go(context);
                    },
                  ),
                  _MenuItem(
                    icon: AppIcons.icBudgetInactive,
                    label: context.strings.budget,
                    background: AppColors.pinkPrimary,
                    onTap: () {
                      context.read<ThemeCubit>().changeTheme(ThemeType.pink);
                      BudgetRoute().go(context);
                    },
                  ),
                  _MenuItem(
                    icon: AppIcons.icSupplierInactive,
                    label: context.strings.supplier,
                    background: AppColors.orangePrimary,
                    iconPadding: EdgeInsets.all(10),
                    onTap: () {
                      context.read<ThemeCubit>().changeTheme(ThemeType.orange);
                      SupplierRoute().go(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    Key? key,
    required this.icon,
    required this.label,
    required this.background,
    this.iconPadding = const EdgeInsets.all(12),
    required this.onTap,
  }) : super(key: key);

  final String icon;
  final String label;
  final Color background;
  final EdgeInsets iconPadding;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 50,
            height: 50,
            child: ContainerWidget(
              background: background,
              padding: iconPadding,
              borderRadius: BorderRadius.circular(60),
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
      ),
    );
  }
}
