import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class InfoIconWidget extends StatelessWidget {
  const InfoIconWidget({
    super.key,
    required this.size,
    this.color,
    this.message = '',
  });

  final String message;
  final double size;
  final Color? color;

  void _showInfoAlert(BuildContext context) {
    if (message.isNotEmpty) {
      showTooltipInformationDialog(context, message: message);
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
