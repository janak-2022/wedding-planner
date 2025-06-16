import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:collection/collection.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class BudgetAnalyticsScreen extends StatefulWidget {
  const BudgetAnalyticsScreen({super.key});

  @override
  State<BudgetAnalyticsScreen> createState() => _BudgetAnalyticsScreenState();
}

class _BudgetAnalyticsScreenState extends State<BudgetAnalyticsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AnalyticsCubit>().getBudgetAnalytics();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AnalyticsCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.budgetAnalytics),
      backgroundColor: AppColors.cTabBackground,
      body: RefreshIndicator(
        key: cubit.refreshKey,
        onRefresh: () => cubit.getBudgetAnalytics(refresh: true),
        child: BlocBuilder<AnalyticsCubit, AnalyticsState>(
          buildWhen: (_, state) {
            return state.maybeWhen(refresh: () => false, orElse: () => true);
          },
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => Center(child: LoadingWidget()),
              success: () => ValueListenableBuilder(
                valueListenable: cubit.budgetData,
                builder: (context, snapshot, _) {
                  return snapshot != null
                      ? _AnalyticsContentWidget(data: snapshot)
                      : SizedBox.shrink();
                },
              ),
              orElse: () => SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }
}

class _AnalyticsContentWidget extends StatelessWidget {
  const _AnalyticsContentWidget({required this.data});

  final BudgetAnalytics data;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TitleContainerWidget(
            title: context.strings.overview,
            content: _AnalyticsOverviewWidget(
              totalBudget: data.totalBudget,
              totalPaid: data.totalPaid,
            ),
          ),
          SizedBox(height: 10),
          TitleContainerWidget(
            title: context.strings.status,
            onInfoTap: () {},
            content: _AnalyticsStatusWidget(data: data.distinctStatus),
          ),
          SizedBox(height: 10),
          _AnalyticsWeeklyWidget(data: data.distinctWeek),
          SizedBox(height: 10),
          TitleContainerWidget(
            title: context.strings.category,
            onInfoTap: () {},
            content: _AnalyticsCategoryWidget(data: data.distinctCategory),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

class _AnalyticsOverviewWidget extends StatelessWidget {
  const _AnalyticsOverviewWidget({
    required this.totalBudget,
    required this.totalPaid,
  });

  final int totalBudget;
  final int totalPaid;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _buildDataWidget(
            context,
            icon: AppIcons.icTotalBudget,
            title: context.strings.totalBudget,
            count: totalBudget.toString(),
          ),
        ),
        Expanded(
          child: _buildDataWidget(
            context,
            icon: AppIcons.icTotalPaid,
            title: context.strings.totalPaid,
            count: totalPaid.toString(),
          ),
        ),
      ],
    );
  }

  Widget _buildDataWidget(
    BuildContext context, {
    required String icon,
    required String title,
    required String count,
  }) {
    return Row(
      children: [
        ThemeIconWidget(icon: icon, size: 44),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: context.textStyles.textStyle12.copyWith(
                color: AppColors.cTextLight,
              ),
            ),
            ProfileBuilderWidget(
              builder: (context, data) {
                return Text(
                  '${data.getCurrency().symbol}${count}',
                  style: context.textStyles.textStyle24.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _AnalyticsStatusWidget extends StatelessWidget {
  const _AnalyticsStatusWidget({required this.data});

  final List<BudgetAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final tasks = BudgetStatus.values.map((element) {
      return data.firstWhereOrNull((e) => e.status == element) ??
          BudgetAnalyticsCount(name: element.name, status: element);
    });

    final items = tasks.map((e) {
      final status = e.status?.when(
        paid: () => context.strings.paid,
        booked: () => context.strings.planned,
        planning: () => context.strings.remaining,
      );

      return ChartData(
        value: e.count,
        label: status ?? context.strings.notSelected,
      );
    }).toList();

    items.sort((a, b) {
      if (a.label == context.strings.notSelected) return 1;
      if (b.label == context.strings.notSelected) return -1;
      return 0;
    });

    return Padding(
      padding: EdgeInsets.only(top: 10),
      child: BarChartWidget(data: items),
    );
  }
}

class _AnalyticsWeeklyWidget extends StatelessWidget {
  const _AnalyticsWeeklyWidget({required this.data});

  final List<BudgetAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AnalyticsCubit>();

    final items = data.map((e) {
      return MultiChartData(
        label: e.name,
        values: [e.totalPaid, e.totalPending, e.totalAllocated],
      );
    }).toList();

    items.sort((a, b) {
      if (a.label == context.strings.notSelected) return 1;
      if (b.label == context.strings.notSelected) return -1;
      return 0;
    });

    return ContainerWidget(
      background: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ValueListenableBuilder(
            valueListenable: cubit.date,
            builder: (context, snapshot, _) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextButton.icon(
                        label: Text(context.strings.date),
                        iconAlignment: IconAlignment.end,
                        icon: InfoIconWidget(size: 16, onTap: () {}),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.cTextDark,
                        ),
                        onPressed: () {
                          showInvitationInformationDialog(
                            context,
                            message: context.strings.invitationDetails,
                          );
                        },
                      ),
                      Text(
                        '${context.strings.date}: ${snapshot.toStartDate()} - ${snapshot.toEndDate()}',
                        style: context.textStyles.textStyle12.copyWith(
                          color: AppColors.cTextLight,
                        ),
                      ),
                    ],
                  ),
                  MonthPickerBuilder(
                    selected: snapshot,
                    onDateChange: (value) {
                      cubit.date.value = value;
                      cubit.refreshKey.currentState?.show();
                    },
                  ),
                ],
              );
            },
          ),
          SizedBox(height: 10),
          Divider(),
          SizedBox(height: 20),
          BarChartMultiLevelWidget(data: items),
        ],
      ),
    );
  }
}

class _AnalyticsCategoryWidget extends StatelessWidget {
  const _AnalyticsCategoryWidget({required this.data});

  final List<BudgetAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: data.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, _) => SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = data[index];
        final icon = CategoryIcon.fromName(item.icon);

        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.cTabBackground,
                shape: BoxShape.circle,
              ),
              child: icon != null
                  ? CategoryIconWidget(icon: icon, size: 24)
                  : SvgPicture.asset(
                      AppIcons.icCategory,
                      width: 24,
                      height: 24,
                    ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item.name.isNotEmpty
                            ? item.name
                            : context.strings.others,
                        style: context.textStyles.textStyle14.copyWith(
                          height: 1,
                        ),
                      ),
                      Text(
                        '${item.count}/${item.totalAllocated}',
                        style: context.textStyles.textStyle12.copyWith(
                          color: AppColors.cTextLight,
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  PrimerProgressBar(
                    showLegend: false,
                    maxTotalValue: item.totalAllocated,
                    barStyle: SegmentedBarStyle(
                      gap: 0.1,
                      size: 6,
                      padding: EdgeInsets.zero,
                    ),
                    segments: [
                      Segment(
                        value: item.count,
                        color: Theme.of(context).primaryColor,
                      ),
                      Segment(
                        value: item.totalAllocated - item.count,
                        color: Theme.of(context).primaryColor.getColorShade(10),
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
