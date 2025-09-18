import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class DoughnutChartWidget extends StatelessWidget {
  const DoughnutChartWidget({
    super.key,
    required this.data,
    this.reverseColor = false,
  });

  final List<ChartData> data;
  final bool reverseColor;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).primaryColor.getColorShade(4);

    return Column(
      children: [
        SizedBox(height: 5),
        AspectRatio(
          aspectRatio: 2,
          child: PieChart(
            PieChartData(
              sections: List.generate(data.length, (index) {
                final rIndex = reverseColor ? (data.length - 1) - index : index;

                return PieChartSectionData(
                  value: data[index].value.toDouble(),
                  color: color.getColorShade(rIndex, totalShades: data.length),
                  radius: 30,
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
              centerSpaceRadius: 40,
              sectionsSpace: 1,
            ),
          ),
        ),
        SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.start,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: List.generate(data.length, (index) {
            final rIndex = reverseColor ? (data.length - 1) - index : index;

            return Container(
              decoration: BoxDecoration(
                color: color.getColorShade(rIndex, totalShades: data.length),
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
