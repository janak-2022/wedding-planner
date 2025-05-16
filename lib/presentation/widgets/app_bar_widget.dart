import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({this.title, this.onBack, this.profile = true});

  final String? title;
  final VoidCallback? onBack;
  final bool profile;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();

    return AppBar(
      surfaceTintColor: Colors.transparent,
      leading: context.canPop().when(
            () => IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: onBack ?? context.pop,
        ),
            () => IconButton(
              icon: Icon(Icons.arrow_back_ios_new_rounded),
              onPressed: () => null,
            ),
      ),
      title: Text(title ?? context.strings.appName),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
