import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:perfect_wedding_planner/core/theme/app_colors.dart';
import 'package:perfect_wedding_planner/core/theme/text_styles.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';

class WebContextMenu extends StatelessWidget {
  final Widget child;
  final List<ContextMenuAction> actions;
  
  const WebContextMenu({
    Key? key,
    required this.child,
    required this.actions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!PlatformUtils.isWeb) {
      return child;
    }
    
    return GestureDetector(
      onSecondaryTapDown: (details) {
        _showContextMenu(context, details.globalPosition);
      },
      child: child,
    );
  }
  
  void _showContextMenu(BuildContext context, Offset position) {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    
    showMenu(
      context: context,
      position: RelativeRect.fromRect(
        position & const Size(40, 40),
        Offset.zero & overlay.size,
      ),
      items: actions.map((action) => PopupMenuItem(
        value: action,
        child: Row(
          children: [
            if (action.icon != null) ...[
              Icon(action.icon, size: 18, color: AppColors.textMedium),
              const SizedBox(width: 12),
            ],
            Text(
              action.label,
              style: TextStyles.body2,
            ),
            if (action.shortcut != null) ...[
              const Spacer(),
              Text(
                action.shortcut!,
                style: TextStyles.caption.copyWith(
                  color: AppColors.textMedium,
                ),
              ),
            ],
          ],
        ),
      )).toList(),
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ).then((selectedAction) {
      if (selectedAction != null) {
        selectedAction.onPressed();
      }
    });
  }
}

class ContextMenuAction {
  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final String? shortcut;
  
  const ContextMenuAction({
    required this.label,
    required this.onPressed,
    this.icon,
    this.shortcut,
  });
}

class WebKeyboardShortcuts extends StatelessWidget {
  final Widget child;
  final Map<LogicalKeySet, VoidCallback> shortcuts;
  
  const WebKeyboardShortcuts({
    Key? key,
    required this.child,
    required this.shortcuts,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!PlatformUtils.isWeb) {
      return child;
    }
    
    return Shortcuts(
      shortcuts: shortcuts,
      child: Actions(
        actions: {
          for (final entry in shortcuts.entries)
            CallbackAction<Intent>: CallbackAction<Intent>(
              onInvoke: (intent) => entry.value(),
            ),
        },
        child: Focus(
          autofocus: true,
          child: child,
        ),
      ),
    );
  }
}