import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class MultiChartData {
  final String label;
  final List<int> values;

  MultiChartData({required this.label, required this.values});
}

class BarChartMultiLevelWidget extends StatelessWidget {
  const BarChartMultiLevelWidget({super.key, required this.data});

  final List<MultiChartData> data;

  static double getMaxY(List<MultiChartData> data) {
    if (data.isNotEmpty) {
      final max = data
          .expand((d) => d.values)
          .fold<int>(0, (prev, el) => el > prev ? el : prev);

      final adjustedMax = (max * 1.1).ceilToDouble();
      return adjustedMax > 0 ? adjustedMax : 10;
    }
    return 10;
  }

  static double getInterval(List<MultiChartData> data) {
    final maxY = getMaxY(data);
    if (maxY <= 5) return 1;
    if (maxY <= 10) return 2;
    if (maxY <= 20) return 5;
    if (maxY <= 50) return 10;
    return (maxY / 5).ceilToDouble();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2,
      child: BarChart(
        BarChartData(
          maxY: getMaxY(data),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  return Text(
                    data[value.toInt()].label ?? '',
                    style: context.textStyles.textStyle12.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.cTextLight,
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: getInterval(data),
                reservedSize: 20,
                getTitlesWidget: (value, _) {
                  return Text(
                    value.toInt().toString(),
                    style: context.textStyles.textStyle10.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.cTextLight,
                    ),
                  );
                },
              ),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: getInterval(data),
            getDrawingHorizontalLine: (value) {
              return FlLine(color: AppColors.cDivider, strokeWidth: 0.5);
            },
          ),
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              HorizontalLine(
                y: getMaxY(data),
                color: AppColors.cDivider,
                strokeWidth: 0.5,
              ),
              HorizontalLine(y: 0, color: AppColors.cDivider, strokeWidth: 0.5),
            ],
          ),
          barGroups: List.generate(data.length, (index) {
            final weekData = data[index];

            return BarChartGroupData(
              x: index,
              barRods: List.generate(weekData.values.length, (i) {
                final color = Theme.of(context).primaryColor.getColorShade(4);

                return BarChartRodData(
                  toY: weekData.values[i].toDouble(),
                  width: 8,
                  color: color.getColorShade(
                    i,
                    totalShades: weekData.values.length,
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(13),
                    topRight: Radius.circular(13),
                  ),
                );
              }),
              barsSpace: 1,
              showingTooltipIndicators: [],
            );
          }),
          barTouchData: BarTouchData(enabled: false),
        ),
      ),
    );
  }
}
