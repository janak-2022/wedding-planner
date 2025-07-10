import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class HomeTasksWidget extends StatelessWidget {
  const HomeTasksWidget({super.key, required this.items});

  final List<ChecklistGroup> items;

  Color getColorShade(int index) {
    return AppColors.greenPrimary.getColorShade(
      index,
      totalShades: items.length,
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = items.fold(0, (sum, e) => sum + e.count);

    final done = items.firstWhere((e) => e.groupName == context.strings.done);

    return HomeSectionWidget(
      icon: AppIcons.icChecklistInactive,
      title: '${context.strings.totalTasks}: $total',
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 16, 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListView.separated(
              itemCount: items.length,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = items[index];

                return Row(
                  children: [
                    ContainerWidget(
                      padding: EdgeInsets.all(5),
                      borderRadius: BorderRadius.circular(10),
                      background: getColorShade(index + 1),
                      child: Container(),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item.groupName,
                        style: context.textStyles.textStyle12,
                      ),
                    ),
                    Text(
                      item.count.toString(),
                      style: context.textStyles.textStyle12,
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: 10),
            PrimerProgressBar(
              showLegend: false,
              maxTotalValue: 3,
              barStyle: SegmentedBarStyle(
                gap: 0.1,
                padding: EdgeInsets.zero,
                backgroundColor: getColorShade(3),
              ),
              segments: [
                Segment(value: 1, color: getColorShade(1)),
                Segment(value: 1, color: getColorShade(2)),
                Segment(value: 1, color: getColorShade(3)),
              ],
            ),
            SizedBox(height: 8),
            Text(
              context.strings.outOfDone.format([done.count, total]),
              style: context.textStyles.textStyle10.copyWith(
                color: AppColors.cTextLight,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
