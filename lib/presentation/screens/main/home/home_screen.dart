import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(body: ConstructionWidget());
  }
}
