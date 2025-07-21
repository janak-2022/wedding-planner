import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class EarningsGraphWidget extends StatelessWidget {
  const EarningsGraphWidget({
    super.key,
    required this.labels,
    required this.data,
  });

  final List<String> labels;
  final List<FlSpot> data;

  @override
  Widget build(BuildContext context) {
    // 1. Calculate max and min from data
    final double maxY =
        (data.map((e) => e.y).reduce((a, b) => a > b ? a : b) * 1.2)
            .ceilToDouble();
    final double minY =
        (data.map((e) => e.y).reduce((a, b) => a < b ? a : b) * 0.8)
            .floorToDouble();

    return AspectRatio(
      aspectRatio: 2,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const ClampingScrollPhysics(),
        child: Container(
          width: labels.length * 40,
          color: Theme.of(context).primaryColor,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: LineChart(
            LineChartData(
              minY: minY,
              maxY: maxY,
              gridData: FlGridData(show: false),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if ((value - index).abs() < 0.01 &&
                          index >= 0 &&
                          index < labels.length) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(
                            labels[index],
                            style: context.textStyles.textStyle12.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                    reservedSize: 30,
                  ),
                ),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: data,
                  isCurved: true,
                  color: Colors.white,
                  barWidth: 1,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) {
                      return FlDotCirclePainter(
                        radius: 4,
                        color: Colors.white,
                        strokeWidth: 2,
                        strokeColor: Colors.white,
                      );
                    },
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    color: AppColors.greenPrimary.withValues(alpha: 0.2),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
