import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeSuppliersWidget extends StatelessWidget {
  const HomeSuppliersWidget({super.key, required this.items});

  final List<SupplierGroup> items;

  @override
  Widget build(BuildContext context) {
    final total = this.items.fold(0, (sum, e) => sum + e.count);

    final data = this.items.reversed.map((e) {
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
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 2.3,
              child: PieChart(
                PieChartData(
                  sections: List.generate(data.length, (index) {
                    final color = AppColors.orangePrimary.getColorShade(4);

                    return PieChartSectionData(
                      value: data[index].value.toDouble(),
                      color: color.getColorShade(
                        index,
                        totalShades: data.length,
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
            LayoutBuilder(
              builder: (context, constraints) {
                final double spacing = 6;
                final double totalSpacing = spacing * 1;
                final double itemWidth = (constraints.maxWidth - totalSpacing) / 2;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: List.generate(data.length, (index) {
                    final item = data[index];
                    return SizedBox(
                      width: itemWidth,
                      child: _StatusButtonWidget(
                        title: '${item.label} ${item.value}',
                        background: AppColors.orangePrimary.getColorShade(
                          index + 1,
                          totalShades: data.length,
                        ),
                      ),
                    );
                  }),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

class _StatusButtonWidget extends StatelessWidget {
  const _StatusButtonWidget({
    required this.title,
    required this.background,
  });

  final String title;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      background: background,
      borderRadius: BorderRadius.circular(6),
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Center(
        child: Text(
          title,
          style: context.textStyles.textStyle8.copyWith(height: 1, fontSize: 9),
        ),
      ),
    );
  }
}
