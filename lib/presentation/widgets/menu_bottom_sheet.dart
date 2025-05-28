import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/core/index.dart';

enum MenuType { sortFilter, analytics, select, search, export, none }

class MenuBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(width: 20),
              Expanded(
                child: Text(
                  context.strings.menu,
                  style: context.textStyles.textStyle22.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  context.pop(MenuType.none);
                },
                icon: SvgPicture.asset(AppIcons.icClose),
              ),
              SizedBox(width: 8),
            ],
          ),
          MenuItem(
            menuTitle: context.strings.sortAndFilter,
            menuIcon: AppIcons.icSortFilter,
            onTap: () => context.pop(MenuType.sortFilter),
          ),
          Divider(thickness: 1, indent: 80),
          MenuItem(
            menuTitle: context.strings.analytics,
            menuIcon: AppIcons.icAnalytics,
            onTap: () => context.pop(MenuType.analytics),
          ),
          Divider(thickness: 1, indent: 80),
          MenuItem(
            menuTitle: context.strings.select,
            menuIcon: AppIcons.icSelect,
            onTap: () => context.pop(MenuType.select),
          ),
          Divider(thickness: 1, indent: 80),
          MenuItem(
            menuTitle: context.strings.search,
            menuIcon: AppIcons.icSearch,
            onTap: () => context.pop(MenuType.search),
          ),
          Divider(thickness: 1, indent: 80),
          MenuItem(
            menuTitle: context.strings.export,
            menuIcon: AppIcons.icExport,
            onTap: () => context.pop(MenuType.export),
          ),
          Divider(thickness: 1, indent: 80),
        ],
      ),
    );
  }
}

class MenuItem extends StatelessWidget {
  final String menuTitle;
  final String menuIcon;
  final VoidCallback onTap;

  const MenuItem({
    super.key,
    required this.menuTitle,
    required this.menuIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 20),
            SvgPicture.asset(menuIcon, height: 44, width: 44),
            SizedBox(width: 16),
            Text(
              menuTitle,
              style: context.textStyles.textStyle14.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 20),
          ],
        ),
      ),
    );
  }
}
