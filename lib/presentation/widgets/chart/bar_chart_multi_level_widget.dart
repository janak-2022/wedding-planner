import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class MultiChartData {
  final String label;
  final List<ChartData> values;

  MultiChartData({required this.label, required this.values});

  @override
  String toString() => 'MultiChartData{label: $label, values: $values}';
}

class BarChartMultiLevelWidget extends StatelessWidget {
  const BarChartMultiLevelWidget({
    super.key,
    required this.data,
    this.reverseColor = false,
  });

  final List<MultiChartData> data;
  final bool reverseColor;

  static double getMaxY(List<MultiChartData> data) {
    if (data.isNotEmpty) {
      final max = data
          .expand((d) => d.values)
          .fold<int>(0, (prev, el) => el.value > prev ? el.value : prev);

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
    final color = Theme.of(context).primaryColor;

    return Column(
      children: [
        AspectRatio(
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
                    getTitlesWidget: (value, _) {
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
                  HorizontalLine(
                    y: 0,
                    color: AppColors.cDivider,
                    strokeWidth: 0.5,
                  ),
                ],
              ),
              barGroups: List.generate(data.length, (index) {
                final weekData = data[index];
                final rIndex = reverseColor ? (data.length - 1) - index : index;

                return BarChartGroupData(
                  x: index,
                  barRods: List.generate(weekData.values.length, (i) {
                    return BarChartRodData(
                      toY: weekData.values[i].value.toDouble(),
                      width: 8,
                      color: color.getColorShade(
                        rIndex,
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
        ),
        _buildLegends(context),
      ],
    );
  }

  Widget _buildLegends(BuildContext context) {
    if (data.isNotEmpty && data.first.values.isNotEmpty) {
      final color = Theme.of(context).primaryColor;

      final valueCount = data.first.values.length;

      return Padding(
        padding: const EdgeInsets.only(top: 10, bottom: 2),
        child: Wrap(
          spacing: 16,
          runSpacing: 8,
          children: List.generate(valueCount, (i) {
            final label = data.first.values[i].label;

            final rIndex = reverseColor
                ? (data.first.values.length - 1) - i
                : i;

            return LegendItem(
              color: color.getColorShade(
                rIndex,
                totalShades: valueCount,
              ),
              label: label,
            );
          }),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}

class LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const LegendItem({required this.color, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          margin: const EdgeInsets.only(right: 6),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).textTheme.bodySmall?.color,
          ),
        ),
      ],
    );
  }
}
