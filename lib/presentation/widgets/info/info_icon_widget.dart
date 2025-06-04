import 'package:flutter/material.dart';

class InfoIconWidget extends StatelessWidget {
  const InfoIconWidget({super.key, required this.size, required this.onTap});

  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(Icons.info_outline),
      color: Theme.of(context).primaryColor,
      style: IconButton.styleFrom(
        iconSize: size,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
