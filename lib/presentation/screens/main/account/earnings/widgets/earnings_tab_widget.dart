import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class EarningsTabWidget extends StatelessWidget {
  const EarningsTabWidget({super.key, required this.controller});

  final TabController? controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: kToolbarHeight - 15,
      color: Theme.of(context).primaryColor,
      child: TabBar(
        controller: controller,
        tabAlignment: TabAlignment.fill,
        unselectedLabelColor: Colors.white,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.white, width: 2),
          ),
        ),
        tabs: [
          Tab(text: context.strings.month),
          Tab(text: context.strings.year),
        ],
      ),
    );
  }
}
