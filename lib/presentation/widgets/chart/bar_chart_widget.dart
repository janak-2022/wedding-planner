import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class BarChartWidget extends StatelessWidget {
  const BarChartWidget({super.key, required this.data});

  final List<ChartData> data;

  static double getMaxY(List<ChartData> data) {
    if (data.isEmpty) return 10;

    final max = data.map((e) => e.value).reduce((a, b) => a > b ? a : b);
    final rounded = ((max / 10).ceil() * 10).toDouble();
    return rounded > 0 ? rounded : 10;
  }

  static double getInterval(List<ChartData> data) {
    final maxY = getMaxY(data);
    if (maxY <= 5) return 1;
    if (maxY <= 10) return 2;
    if (maxY <= 20) return 5;
    if (maxY <= 50) return 10;
    return (maxY / 5).ceilToDouble();
  }

  @override
  Widget build(BuildContext context) {
    logger.fine(data);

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
                  return Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      data[value.toInt()].label,
                      style: context.textStyles.textStyle12.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.cTextLight,
                      ),
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: getInterval(data),
                reservedSize: 26,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toShortAmount(allowDecimal: false).toString(),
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
            final color = Theme.of(context).primaryColor;
            final rIndex = (data.length - 1) - index;

            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  width: 26,
                  toY: data[index].value.toDouble(),
                  color: color.getColorShade(rIndex, totalShades: data.length),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(13),
                    topRight: Radius.circular(13),
                  ),
                ),
              ],
              showingTooltipIndicators: data[index].value > 0 ? [0] : [],
            );
          }),
          barTouchData: BarTouchData(
            enabled: false,
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (group) => AppColors.cTabBackground,
              tooltipBorderRadius: BorderRadius.circular(20),
              tooltipPadding: EdgeInsets.fromLTRB(6, 9, 6, 6),
              tooltipMargin: -10,
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                return BarTooltipItem(
                  rod.toY.round().toString().padLeft(2, '0'),
                  context.textStyles.textStyle10.copyWith(
                    fontWeight: FontWeight.w500,
                    height: 0.5,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
