import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class InfoIconWidget extends StatelessWidget {
  const InfoIconWidget({
    super.key,
    required this.size,
    this.color,
    this.tooltip = '',
  });

  final String tooltip;
  final double size;
  final Color? color;

  void _showInfoAlert(BuildContext context) {
    if (tooltip.isNotEmpty) {
      showTooltipInformationDialog(context, message: tooltip);
    }
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => _showInfoAlert(context),
      icon: Icon(Icons.info_outline),
      color: color ?? Theme.of(context).primaryColor,
      style: IconButton.styleFrom(
        iconSize: size,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
