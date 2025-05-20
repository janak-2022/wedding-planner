import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({this.title, this.onBack});

  final String? title;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      leading: context.canPop().when(
        () => IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: onBack ?? context.pop,
        ),
        () => null,
      ),
      title: title != null ? Text(title ?? context.strings.appName) : null,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
