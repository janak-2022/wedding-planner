import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeGuestsWidget extends StatelessWidget {
  const HomeGuestsWidget({super.key, required this.items});

  final List<GuestGroup> items;

  @override
  Widget build(BuildContext context) {
    final total = this.items.fold(0, (sum, e) => sum + e.count);

    final items = this.items.reversed.map((e) {
      final status = Status.fromString(e.groupName);
      return ChartData(
        value: e.count,
        label: status?.localizedValue(context) ?? '',
      );
    }).toList();

    return HomeSectionWidget(
      icon: AppIcons.icGuestsInactive,
      title: '${context.strings.guests}: $total',
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 16, 16, 10),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 2.5,
              child: PieChart(
                PieChartData(
                  sections: List.generate(items.length, (index) {
                    final color = AppColors.bluePrimary.getColorShade(4);

                    return PieChartSectionData(
                      value: items[index].value.toDouble(),
                      color: color.getColorShade(
                        index,
                        totalShades: items.length,
                      ),
                      radius: 16,
                      title: '',
                    );
                  }),
                  centerSpaceRadius: 22,
                  sectionsSpace: 1,
                ),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

