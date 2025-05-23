import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class CountData {
  CountData({required this.guestCount, required this.statusName});

  final int guestCount;
  final String statusName;
}

class GuestCounterWidget extends StatelessWidget {
  const GuestCounterWidget({
    super.key,
    required this.items,
    required this.baseColor,
  });

  final Color baseColor;
  final List<CountData> items;

  @override
  Widget build(BuildContext context) {
    final total = items.fold(0, (previousValue, element) {
      return previousValue + element.guestCount;
    });

    return ContainerWidget(
      child: Column(
        children: [
          Text(
            '${context.strings.totalGuests}: ${total}',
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
                value: items[index].guestCount,
                color: baseColor.getColorShade(
                  index + 1,
                  totalShades: items.length,
                ),
              );
            }),
          ),
          const SizedBox(height: 10),
          GuestStatusCountWidget(items: items),
        ],
      ),
    );
  }
}

class GuestStatusCountWidget extends StatelessWidget {
  const GuestStatusCountWidget({super.key, required this.items});

  final List<CountData> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(items.length, (index) {
        return StatusTextWidget(
          text: '${items[index].statusName} ${items[index].guestCount}',
        );
      }),
    );
  }
}

class StatusTextWidget extends StatelessWidget {
  final String text;

  const StatusTextWidget({super.key, required this.text});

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
