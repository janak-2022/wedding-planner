import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    this.title,
    this.onBack,
    this.onClose,
    this.automaticallyDrawer = false,
    this.automaticallyBackButton = true,
    this.onFilter,
  });

  final String? title;
  final VoidCallback? onBack;
  final VoidCallback? onClose;
  final bool automaticallyDrawer;
  final bool automaticallyBackButton;
  final void Function(MenuType type)? onFilter;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      leading: Builder(
        builder: (context) {
          if (onClose != null) {
            return IconButton(
              icon: Icon(Icons.close),
              style: IconButton.styleFrom(minimumSize: Size(40, 40)),
              onPressed: () => onClose?.call(),
            );
          } else if (automaticallyBackButton && context.canPop()) {
            return IconButton(
              icon: Icon(Icons.arrow_back_ios_new_rounded),
              style: IconButton.styleFrom(minimumSize: Size(40, 40)),
              onPressed: onBack ?? context.pop,
            );
          } else if (automaticallyDrawer && Scaffold.maybeOf(context)?.hasDrawer == true) {
            return IconButton(
              icon: SvgPicture.asset(AppIcons.icDrawerMenu),
              style: IconButton.styleFrom(minimumSize: Size(40, 40)),
              onPressed: () => Scaffold.of(context).openDrawer(),
            );
          }
          return const SizedBox.shrink();
        },
      ),
      title: title != null ? Text(title ?? context.strings.appName) : null,
      actions: [
        if (onFilter != null)
          IconButton(
            onPressed: () async {
              final result = await showMenuDialog(context);
              if (result != MenuType.logout) {
                onFilter?.call(result ?? MenuType.none);
              } else {
                context.read<ProfileCubit>().onLogout(context);
              }
            },
            icon: SvgPicture.asset(AppIcons.icBottomMenu),
            style: IconButton.styleFrom(minimumSize: Size(40, 40)),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
