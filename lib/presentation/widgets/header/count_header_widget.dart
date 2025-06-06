import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class CountData {
  CountData({required this.count, required this.name});

  final int count;
  final String name;
}

class CountHeaderWidget extends StatelessWidget {
  const CountHeaderWidget({
    super.key,
    required this.title,
    required this.items,
  });

  final String title;
  final List<CountData> items;

  @override
  Widget build(BuildContext context) {
    final total = items.fold(0, (previousValue, element) {
      return previousValue + element.count;
    });

    return ContainerWidget(
      child: Column(
        children: [
          Text(
            '${title}: ${total}',
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          PrimerProgressBar(
            showLegend: false,
            maxTotalValue: total > 0 ? total : 100,
            barStyle: SegmentedBarStyle(
              gap: 0.1,
              padding: EdgeInsets.zero,
              backgroundColor: Theme.of(context).primaryColor.getColorShade(10),
            ),
            segments: List.generate(items.length, (index) {
              return Segment(
                value: items[index].count,
                color: Theme.of(context).primaryColor.getColorShade(
                  index + 1,
                  totalShades: items.length,
                ),
              );
            }),
          ),
          const SizedBox(height: 10),
          _StatusCountWidget(items: items),
        ],
      ),
    );
  }
}

class _StatusCountWidget extends StatelessWidget {
  const _StatusCountWidget({required this.items});

  final List<CountData> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(items.length, (index) {
        return _StatusTextWidget(
          text: '${items[index].name} ${items[index].count}',
        );
      }),
    );
  }
}

class _StatusTextWidget extends StatelessWidget {
  final String text;

  const _StatusTextWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textStyles.textStyle10.copyWith(
        color: AppColors.cTextLight,
      ),
    );
  }
}
