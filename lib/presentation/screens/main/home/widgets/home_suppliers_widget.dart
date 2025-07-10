import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeSuppliersWidget extends StatelessWidget {
  const HomeSuppliersWidget({super.key, required this.items});

  final List<SupplierGroup> items;

  @override
  Widget build(BuildContext context) {
    final total = this.items.fold(0, (sum, e) => sum + e.count);

    final items = this.items.reversed.map((e) {
      final status = SupplierStatus.fromString(e.groupName);
      return ChartData(
        value: e.count,
        label: status?.localizedValue(context) ?? '',
      );
    }).toList();

    return HomeSectionWidget(
      icon: AppIcons.icSupplierInactive,
      title: '${context.strings.supplier}: $total',
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 16, 16, 10),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 2.5,
              child: PieChart(
                PieChartData(
                  sections: List.generate(items.length, (index) {
                    final color = AppColors.orangePrimary.getColorShade(4);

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
