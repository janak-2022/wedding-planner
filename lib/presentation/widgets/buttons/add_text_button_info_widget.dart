import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class AddTextButtonInfoWidget extends StatelessWidget {

  const AddTextButtonInfoWidget({
    super.key,
    required this.text,
    this.tooltip = '',
    this.onPressed,
  });

  final String text;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: Theme.of(context).primaryColor,
        padding: EdgeInsets.symmetric(horizontal: 6),
        textStyle: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w600,
          color: Theme.of(context).primaryColor,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add, color: Theme.of(context).primaryColor),
          const SizedBox(width: 6),
          Text(text),
          const SizedBox(width: 6),
          InfoIconWidget(size: 18, tooltip: tooltip),
        ],
      ),
    );
  }
}
