import 'package:flutter/material.dart';

class BottomContainerWidget extends StatelessWidget {
  const BottomContainerWidget({
    super.key,
    this.child,
    this.backgroundColor = Colors.transparent,
  });

  final Widget? child;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      padding: EdgeInsets.fromLTRB(20, 20, 20, 50),
      child: child,
    );
  }
}
