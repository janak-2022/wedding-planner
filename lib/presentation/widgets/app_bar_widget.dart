import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    this.title,
    this.onBack,
    this.automaticallyBackButton = true,
    this.onFilterMenuTap,
  });

  final String? title;
  final VoidCallback? onBack;
  final bool automaticallyBackButton;
  final VoidCallback? onFilterMenuTap;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      leading: (context.canPop() && automaticallyBackButton).when(
        () => IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: onBack ?? context.pop,
          style: IconButton.styleFrom(minimumSize: Size(40, 40)),
        ),
        () => null,
      ),
      title: title != null ? Text(title ?? context.strings.appName) : null,
      actions: [
        if (onFilterMenuTap != null)
          IconButton(
            onPressed: onFilterMenuTap,
            icon: SvgPicture.asset(AppIcons.icBottomMenu),
            style: IconButton.styleFrom(minimumSize: Size(40, 40)),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
