import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

enum MenuType { sortFilter, analytics, select, search, reset, export, none }

class MenuBottomSheetWidget extends StatelessWidget {
  const MenuBottomSheetWidget({this.reset = false});

  final bool reset;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(width: 20),
              Text(
                context.strings.menu,
                style: context.textStyles.textStyle22.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Spacer(),
              IconButton(
                icon: Icon(Icons.close_rounded, color: AppColors.cTextLight),
                style: IconButton.styleFrom(
                  iconSize: 26,
                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () => context.pop(MenuType.none),
              ),
              SizedBox(width: 10),
            ],
          ),
          SizedBox(height: 10),
          _MenuItemWidget(
            menuTitle: context.strings.sortAndFilter,
            menuIcon: AppIcons.icSortFilter,
            onTap: () => context.pop(MenuType.sortFilter),
          ),
          Divider(thickness: 1, indent: 80),
          _MenuItemWidget(
            menuTitle: context.strings.analytics,
            menuIcon: AppIcons.icAnalytics,
            onTap: () => context.pop(MenuType.analytics),
          ),
          Divider(thickness: 1, indent: 80),
          _MenuItemWidget(
            menuTitle: context.strings.select,
            menuIcon: AppIcons.icSelect,
            onTap: () => context.pop(MenuType.select),
          ),
          Divider(thickness: 1, indent: 80),
          _MenuItemWidget(
            menuTitle: context.strings.search,
            menuIcon: AppIcons.icSearch,
            onTap: () => context.pop(MenuType.search),
          ),
          Divider(thickness: 1, indent: 80),
          ...reset
              ? [
                  _MenuItemWidget(
                    menuTitle: context.strings.reset,
                    menuIcon: AppIcons.icReset,
                    onTap: () => context.pop(MenuType.reset),
                  ),
                  Divider(thickness: 1, indent: 80),
                ]
              : [],
          _MenuItemWidget(
            menuTitle: context.strings.export,
            menuIcon: AppIcons.icExportMenu,
            onTap: () => context.pop(MenuType.export),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _MenuItemWidget extends StatelessWidget {
  final String menuTitle;
  final String menuIcon;
  final VoidCallback onTap;

  const _MenuItemWidget({
    required this.menuTitle,
    required this.menuIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ThemeIconWidget(icon: menuIcon, size: 44),
            SizedBox(width: 16),
            Text(
              menuTitle,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
