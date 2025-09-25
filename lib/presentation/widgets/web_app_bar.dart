import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/core/theme/app_colors.dart';
import 'package:perfect_wedding_planner/core/theme/text_styles.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';

class WebAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;
  final Color? backgroundColor;
  final double elevation;
  
  const WebAppBar({
    Key? key,
    required this.title,
    this.actions,
    this.leading,
    this.centerTitle = true,
    this.backgroundColor,
    this.elevation = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isWeb) {
      return Container(
        height: preferredSize.height,
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.surface,
          boxShadow: elevation > 0 ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: elevation,
              offset: const Offset(0, 2),
            ),
          ] : null,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                if (leading != null) ...[
                  leading!,
                  const SizedBox(width: 16),
                ],
                
                if (centerTitle) const Spacer(),
                
                Text(
                  title,
                  style: TextStyles.headline6,
                ),
                
                if (centerTitle) const Spacer(),
                
                if (!centerTitle) const Spacer(),
                
                if (actions != null) ...actions!,
              ],
            ),
          ),
        ),
      );
    }
    
    // Fallback to regular AppBar for mobile
    return AppBar(
      title: Text(title),
      actions: actions,
      leading: leading,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor,
      elevation: elevation,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}