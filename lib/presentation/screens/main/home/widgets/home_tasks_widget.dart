import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class HomeTasksWidget extends StatelessWidget {
  const HomeTasksWidget({super.key, required this.data});

  final ChecklistCount data;

  Color getColorShade(int index) {
    return AppColors.greenPrimary.getColorShade(index, totalShades: 3);
  }

  List<ChecklistGroup> _getChecklistItemCounts() {
    final items = TaskStatus.values.reversed.map((s) {
      final item = data.status.firstWhereOrNull(
        (e) => e.groupName == s.toJson(),
      );
      return item ?? ChecklistGroup(groupName: s.name, count: 0);
    }).toList();

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final items = _getChecklistItemCounts();

    final done = items.firstWhere(
      (e) => TaskStatus.fromString(e.groupName) == TaskStatus.done,
    );

    return HomeSectionWidget(
      icon: AppIcons.icChecklistInactive,
      title: '${context.strings.totalTasks}: ${data.total}',
      /*onHeaderTap: () {
        context.read<ThemeCubit>().changeTheme(ThemeType.green);
        ChecklistRoute().go(context);
      },*/
      child: InkWell(
        onTap: () {
          context.read<ThemeCubit>().changeTheme(ThemeType.green);
          ChecklistRoute().go(context);
        },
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

                  final status = TaskStatus.fromString(item.groupName);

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
                          status?.localizedValue(context) ?? '',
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
                maxTotalValue: data.total > 0 ? data.total : 1,
                barStyle: SegmentedBarStyle(
                  gap: 0.1,
                  padding: EdgeInsets.zero,
                  backgroundColor: getColorShade(3),
                ),
                segments: List.generate(items.length, (i) {
                  return Segment(
                    value: items[i].count,
                    color: getColorShade(i + 1),
                  );
                }),
                /*segments: [
                  Segment(value: 1, color: getColorShade(1)),
                  Segment(value: 1, color: getColorShade(2)),
                  Segment(value: 1, color: getColorShade(3)),
                ],*/
              ),
              SizedBox(height: 8),
              Text(
                context.strings.outOfDone.format([done.count, data.total]),
                style: context.textStyles.textStyle10.copyWith(
                  color: AppColors.cTextLight,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
