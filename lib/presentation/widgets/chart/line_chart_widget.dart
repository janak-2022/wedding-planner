import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class LineChartWidget extends StatelessWidget {
  const LineChartWidget({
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
          child: LineChart(
            LineChartData(
              minX: 0,
              minY: 0,
              maxY: getMaxY(data),
              borderData: FlBorderData(show: false),
              lineTouchData: LineTouchData(enabled: false),
              titlesData: FlTitlesData(
                show: true,
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 1,
                    getTitlesWidget: (value, meta) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          '${value.toInt() + 1}',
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
              lineBarsData: List.generate(data.length, (index) {
                final weekData = data[index];
                final rIndex = reverseColor ? (data.length - 1) - index : index;

                return LineChartBarData(
                  isCurved: false,
                  color: color.getColorShade(
                    rIndex,
                    totalShades: data.length,
                  ),
                  barWidth: 2,
                  isStrokeCapRound: true,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(show: false),
                  spots: List.generate(weekData.values.length, (i) {
                    return FlSpot(
                      i.toDouble(),
                      weekData.values[i].value.toDouble(),
                    );
                  }),
                );
              }),
            ),
          ),
        ),
        data.isNotEmpty
            ? Text(
                '(${context.strings.inWeeks})',
                style: context.textStyles.textStyle10.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.cTextLight,
                ),
              )
            : SizedBox.shrink(),
        _buildLegends(context),
      ],
    );
  }

  Widget _buildLegends(BuildContext context) {
    if (data.isNotEmpty) {
      final color = Theme.of(context).primaryColor;

      return Padding(
        padding: const EdgeInsets.only(top: 10, bottom: 2),
        child: Wrap(
          spacing: 16,
          runSpacing: 8,
          children: List.generate(data.length, (i) {
            final rIndex = reverseColor
                ? (data.first.values.length - 1) - i
                : i;

            return LegendItem(
              color: color.getColorShade(
                rIndex,
                totalShades: data.length,
              ),
              label: data[i].label,
            );
          }),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
