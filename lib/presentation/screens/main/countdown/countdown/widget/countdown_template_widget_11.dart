import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget11 extends StatelessWidget {
  const CountdownTemplateWidget11({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(item.layout.frame),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [],
      ),
    );
  }
}
