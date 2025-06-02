import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class CheckCountData {
  CheckCountData({required this.checkCount, required this.statusName});

  final int checkCount;
  final String statusName;
}

class CheckCountsWidget extends StatelessWidget {
  const CheckCountsWidget({
    super.key,
    required this.items,
    required this.baseColor,
  });

  final Color baseColor;
  final List<CheckCountData> items;

  @override
  Widget build(BuildContext context) {
    final total = items.fold(0, (previousValue, element) {
      return previousValue + element.checkCount;
    });

    return ContainerWidget(
      child: Column(
        children: [
          Text(
            '${context.strings.totalTasks}: ${total}',
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          PrimerProgressBar(
            showLegend: false,
            maxTotalValue: total,
            barStyle: SegmentedBarStyle(gap: 0.1, padding: EdgeInsets.zero),
            segments: List.generate(items.length, (index) {
              return Segment(
                value: items[index].checkCount,
                color: baseColor.getColorShade(
                  index + 1,
                  totalShades: items.length,
                ),
              );
            }),
          ),
          const SizedBox(height: 10),
          CheckStatusCountWidget(items: items),
        ],
      ),
    );
  }
}

class CheckStatusCountWidget extends StatelessWidget {
  const CheckStatusCountWidget({super.key, required this.items});

  final List<CheckCountData> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(items.length, (index) {
        return CheckStatusTextWidget(
          text: '${items[index].statusName} ${items[index].checkCount}',
        );
      }),
    );
  }
}

class CheckStatusTextWidget extends StatelessWidget {
  final String text;

  const CheckStatusTextWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textStyles.textStyle12.copyWith(
        color: AppColors.cTextLight,
      ),
    );
  }
}
