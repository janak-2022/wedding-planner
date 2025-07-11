import 'package:collection/collection.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeGuestsWidget extends StatelessWidget {
  const HomeGuestsWidget({super.key, required this.data});

  final GuestCount data;

  List<GuestGroup> _getGuestItemCounts() {
    final items = Status.values.reversed.map((s) {
      final item = data.status.firstWhereOrNull(
        (e) => e.groupName == s.toJson(),
      );
      return item ?? GuestGroup(groupName: s.name, count: 0);
    }).toList();

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final items = _getGuestItemCounts().map((e) {
      final status = Status.fromString(e.groupName);

      return ChartData(
        value: e.count,
        label: status?.localizedValue(context) ?? '',
      );
    }).toList();

    return HomeSectionWidget(
      icon: AppIcons.icGuestsInactive,
      title: '${context.strings.guests}: ${data.total}',
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 2.3,
              child: PieChart(
                PieChartData(
                  sections: List.generate(items.length, (index) {
                    final color = AppColors.bluePrimary.getColorShade(4);

                    return PieChartSectionData(
                      value: items[index].value.toDouble(),
                      color: color.getColorShade(
                        index,
                        totalShades: items.length,
                      ),
                      radius: 16,
                      title: '',
                    );
                  }),
                  centerSpaceRadius: 22,
                  sectionsSpace: 1,
                ),
              ),
            ),
            SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, constraints) {
                final double spacing = 6;
                final double totalSpacing = spacing * 1;
                final double itemWidth =
                    (constraints.maxWidth - totalSpacing) / 2;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: List.generate(items.length, (index) {
                    final item = items[index];
                    return SizedBox(
                      width: itemWidth,
                      child: _StatusButtonWidget(
                        title: '${item.label} ${item.value}',
                        background: AppColors.bluePrimary.getColorShade(
                          index + 1,
                          totalShades: items.length,
                        ),
                      ),
                    );
                  }),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusButtonWidget extends StatelessWidget {
  const _StatusButtonWidget({
    required this.title,
    required this.background,
  });

  final String title;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      background: background,
      borderRadius: BorderRadius.circular(6),
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Center(
        child: Text(
          title,
          style: context.textStyles.textStyle8.copyWith(height: 1, fontSize: 9),
        ),
      ),
    );
  }
}
