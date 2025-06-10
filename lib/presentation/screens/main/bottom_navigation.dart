import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({required this.navigationShell, Key? key})
    : super(key: key ?? const ValueKey<String>('BottomNavigation'));

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final theme = context.read<ThemeCubit>();

    return Scaffold(
      key: Routes().scaffoldKey,
      body: navigationShell,
      bottomNavigationBar: ValueListenableBuilder(
        valueListenable: Routes().isBottomNavVisible,
        builder: (context, snapshot, child) {
          return snapshot && child != null ? child : SizedBox.shrink();
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                offset: const Offset(0, 1),
                blurRadius: 5,
                spreadRadius: 0,
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: navigationShell.currentIndex,
            type: BottomNavigationBarType.fixed,
            selectedIconTheme: IconThemeData(
              color: Theme.of(context).primaryColor,
            ),
            unselectedIconTheme: IconThemeData(color: AppColors.cTextLight),
            selectedItemColor: Theme.of(context).primaryColor,
            unselectedItemColor: AppColors.cTextLight,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            backgroundColor: Colors.white,
            selectedLabelStyle: context.textStyles.textStyle,
            unselectedLabelStyle: context.textStyles.textStyle,
            onTap: (index) {
              if (index == 0 || index == 1) {
                theme.changeTheme(ThemeType.green);
              } else {
                theme.changeTheme(ThemeType.values[index - 1]);
              }
              navigationShell.goBranch(index);
            },
            items: [
              BottomMenuItem.build(
                context: context,
                label: context.strings.home,
                icon: AppIcons.icHomeInactive,
                activeIcon: AppIcons.icHomeActive,
              ),
              BottomMenuItem.build(
                context: context,
                label: context.strings.checklist,
                icon: AppIcons.icChecklistInactive,
                activeIcon: AppIcons.icChecklistActive,
              ),
              BottomMenuItem.build(
                context: context,
                label: context.strings.guests,
                icon: AppIcons.icGuestsInactive,
                activeIcon: AppIcons.icGuestsActive,
              ),
              BottomMenuItem.build(
                context: context,
                label: context.strings.budget,
                icon: AppIcons.icBudgetInactive,
                activeIcon: AppIcons.icBudgetActive,
              ),
              BottomMenuItem.build(
                context: context,
                label: context.strings.supplier,
                icon: AppIcons.icSupplierInactive,
                activeIcon: AppIcons.icSupplierActive,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BottomMenuItem {
  static BottomNavigationBarItem build({
    required BuildContext context,
    required String label,
    required String icon,
    required String activeIcon,
  }) {
    return BottomNavigationBarItem(
      key: ValueKey(label),
      icon: SvgPicture.asset(icon),
      activeIcon: SvgPicture.asset(
        activeIcon,
        colorFilter: ColorFilter.mode(
          Theme.of(context).primaryColor,
          BlendMode.srcIn,
        ),
      ),
      label: label,
    );
  }
}
