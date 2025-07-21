import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class EarningsGraphWidget extends StatelessWidget {
  const EarningsGraphWidget({
    super.key,
    required this.labels,
    required this.data,
    required this.totalAmount,
  });

  final List<String> labels;
  final List<FlSpot> data;
  final String totalAmount;

  @override
  Widget build(BuildContext context) {
    final fullData = List.generate(12, (index) {
      final existing = data.firstWhere(
        (e) => e.x.toInt() == index,
        orElse: () => FlSpot(index.toDouble(), 0),
      );
      return FlSpot(index.toDouble(), existing.y);
    });

    final maxY = (data.map((e) => e.y).fold(0.0, (a, b) => a > b ? a : b) * 1.2)
        .ceilToDouble();

    return Container(
      color: Theme.of(context).primaryColor,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          CurrencyBuilderWidget(
            builder: (context, data) {
              return Text(
                '${data.symbol}$totalAmount',
                style: context.textStyles.textStyle30.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              );
            },
          ),
          const SizedBox(height: 4),
          Text(
            context.strings.totalEarning,
            style: context.textStyles.textStyle12.copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          AspectRatio(
            aspectRatio: 1.7,
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: 11,
                minY: 0,
                maxY: maxY > 0 ? maxY : 100,
                backgroundColor: Colors.transparent,
                gridData: FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();

                        return Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: Text(
                            labels[index],
                            style: context.textStyles.textStyle12.copyWith(
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: fullData,
                    isCurved: true,
                    color: Colors.white,
                    barWidth: 2,
                    isStrokeCapRound: true,
                    belowBarData: BarAreaData(show: false),
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        final isReal = data.any((e) => e.x == spot.x && e.y == spot.y && e.y != 0);
                        if (!isReal) return FlDotCirclePainter(radius: 0);
                        return FlDotCirclePainter(
                          radius: 4,
                          color: Colors.white,
                          strokeWidth: 2,
                          strokeColor: Colors.white,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
