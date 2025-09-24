import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class PieChartWidget extends StatelessWidget {
  const PieChartWidget({super.key, required this.data});

  final List<ChartData> data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 5),
        data.isNotEmpty
            ? AspectRatio(
                aspectRatio: 2,
                child: PieChart(
                  PieChartData(
                    sections: List.generate(data.length, (index) {
                      final color = Theme.of(context).primaryColor;

                      return PieChartSectionData(
                        value: data[index].value.toDouble(),
                        color: color.getColorShade(
                          index,
                          totalShades: data.length,
                        ),
                        radius: 70,
                        title: '',
                        badgePositionPercentageOffset: 1,
                        badgeWidget: Container(
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            color: AppColors.cTabBackground,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '${data[index].value}',
                            style: context.textStyles.textStyle10.copyWith(
                              fontWeight: FontWeight.w500,
                              height: 1,
                            ),
                          ),
                        ),
                      );
                    }),
                    centerSpaceRadius: 0,
                    sectionsSpace: 1,
                  ),
                ),
              )
            : EmptyDataMessage(),
        SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.start,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: List.generate(data.length, (index) {
            final color = Theme.of(context).primaryColor;
            return Container(
              decoration: BoxDecoration(
                color: color.getColorShade(index, totalShades: data.length),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              child: Text(
                '${data[index].label} ${data[index].value}',
                style: context.textStyles.textStyle12,
              ),
            );
          }),
        ),
      ],
    );
  }
}
