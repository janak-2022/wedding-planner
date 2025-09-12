import 'package:collection/collection.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeSuppliersWidget extends StatelessWidget {
  const HomeSuppliersWidget({super.key, required this.data});

  final SupplierCount data;

  List<SupplierGroup> _getSupplierItemCounts() {
    final items = SupplierStatus.values.map((s) {
      final item = data.status.firstWhereOrNull(
        (e) => e.groupName == s.toJson(),
      );
      return item ?? SupplierGroup(groupName: s.name, count: 0);
    }).toList();

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final items = _getSupplierItemCounts().map((e) {
      final status = SupplierStatus.fromString(e.groupName);

      return ChartData(
        value: e.count,
        label: status?.localizedValue(context) ?? '',
      );
    }).toList();

    return HomeSectionWidget(
      icon: AppIcons.icSupplierInactive,
      title: '${context.strings.supplier}: ${data.total}',
      /*onHeaderTap: () {
        context.read<ThemeCubit>().changeTheme(ThemeType.orange);
        GuestsRoute().go(context);
      },*/
      child: InkWell(
        onTap: () {
          context.read<ThemeCubit>().changeTheme(ThemeType.orange);
          GuestsRoute().go(context);
        },
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              AspectRatio(
                aspectRatio: 2.3,
                child: PieChart(
                  PieChartData(
                    sections: _buildChartSections(items),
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
                          background: AppColors.orangePrimary.getColorShade(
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
      ),
    );
  }

  List<PieChartSectionData> _buildChartSections(List<ChartData> items) {
    final total = items.fold<int>(0, (sum, item) => sum + item.value);

    final color = AppColors.orangePrimary.getColorShade(4);

    if (total == 0) {
      return [
        PieChartSectionData(
          value: 1,
          color: AppColors.cDivider,
          title: '',
          radius: 16,
        ),
      ];
    }

    return List.generate(items.length, (index) {
      return PieChartSectionData(
        value: items[index].value.toDouble(),
        color: color.getColorShade(index, totalShades: 4),
        radius: 16,
        title: '',
      );
    });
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
