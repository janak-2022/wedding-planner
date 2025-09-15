import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class HomeBudgetWidget extends StatelessWidget {
  const HomeBudgetWidget({super.key, required this.data});

  final BudgetCount data;

  Color getColorShade(int index) {
    return AppColors.pinkPrimary.getColorShade(index, totalShades: 3);
  }

  List<BudgetGroup> _getBudgetItemCounts(BuildContext context) {
    final paid = data.status.firstWhere((e) {
      return e.groupName == BudgetStatus.paid.toJson();
    });

    final planning = data.status.firstWhere((e) {
      return e.groupName == BudgetStatus.planning.toJson();
    });

    final remaining = data.total - (paid.count + planning.count);

    return [
      paid.copyWith(groupName: context.strings.paid),
      planning.copyWith(groupName: context.strings.planning),
      BudgetGroup(groupName: context.strings.remaining, count: remaining),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final items = _getBudgetItemCounts(context);

    final paid = data.status.firstWhere(
      (e) => BudgetStatus.fromString(e.groupName) == BudgetStatus.paid,
    );

    final percentage = calculatePercentage(paid.count, data.total);

    return ProfileBuilderWidget(
      builder: (context, data) {
        final totalAmount = context.formatAmountWithSymbolAtEnd(
          this.data.total,
          symbol: data.getCurrency().symbol,
        );

        return HomeSectionWidget(
          icon: AppIcons.icBudgetInactive,
          title: '${context.strings.totalBudget}: $totalAmount',
          /*onHeaderTap: () {
            context.read<ThemeCubit>().changeTheme(ThemeType.pink);
            BudgetRoute().go(context);
          },*/
          child: InkWell(
            onTap: () {
              context.read<ThemeCubit>().changeTheme(ThemeType.pink);
              BudgetRoute().go(context);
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

                      final amount = context.formatAmountWithSymbolAtEnd(
                        item.count,
                        symbol: data.getCurrency().symbol,
                      );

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
                            amount,
                            style: context.textStyles.textStyle12,
                          ),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: 10),
                  PrimerProgressBar(
                    showLegend: false,
                    maxTotalValue: this.data.total > 0 ? this.data.total : 1,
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
                    /* segments: [
                      Segment(value: 1, color: getColorShade(1)),
                      Segment(value: 1, color: getColorShade(2)),
                      Segment(value: 1, color: getColorShade(3)),
                    ],*/
                  ),
                  SizedBox(height: 8),
                  Text(
                    context.strings.spent.format([percentage]),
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
      },
    );
  }
}
