import 'package:flutter/material.dart';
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
    this.automaticallyResetButton = false,
    this.onFilter,
    this.actions = const [],
    super.key,
  });

  final String? title;
  final VoidCallback? onBack;
  final VoidCallback? onClose;
  final bool automaticallyDrawer;
  final bool automaticallyBackButton;
  final bool automaticallyResetButton;
  final void Function(MenuType type)? onFilter;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      leading: _buildLeading(context),
      title: title != null ? Text(title ?? context.strings.appName) : null,
      actions: _buildActions(context),
    );
  }

  Widget _buildLeading(BuildContext context) {
    if (onClose != null) {
      return IconButton(
        icon: const Icon(Icons.close),
        style: IconButton.styleFrom(minimumSize: const Size(40, 40)),
        onPressed: onClose,
      );
    }

    if (automaticallyBackButton && !automaticallyDrawer) {
      return IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded),
        style: IconButton.styleFrom(minimumSize: const Size(40, 40)),
        onPressed: onBack ?? context.pop,
      );
    }

    if (automaticallyDrawer && Scaffold.maybeOf(context)?.hasDrawer == true) {
      return IconButton(
        icon: SvgPicture.asset(AppIcons.icDrawerMenu),
        style: IconButton.styleFrom(minimumSize: const Size(40, 40)),
        onPressed: () => Scaffold.of(context).openDrawer(),
      );
    }

    return const SizedBox.shrink();
  }

  List<Widget> _buildActions(BuildContext context) {
    final List<Widget> result = [];

    if (onFilter != null) {
      result.add(
        IconButton(
          icon: SvgPicture.asset(AppIcons.icBottomMenu),
          style: IconButton.styleFrom(minimumSize: const Size(40, 40)),
          onPressed: () async {
            final selected = await showMenuDialog(
              context,
              automaticallyResetButton,
            );
            onFilter?.call(selected ?? MenuType.none);
          },
        ),
      );
    }

    result.addAll(actions);
    return result;
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
