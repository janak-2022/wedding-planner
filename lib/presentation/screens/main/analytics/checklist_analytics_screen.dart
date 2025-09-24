import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class ChecklistAnalyticsScreen extends StatefulWidget {
  const ChecklistAnalyticsScreen({super.key});

  @override
  State<ChecklistAnalyticsScreen> createState() =>
      _ChecklistAnalyticsScreenState();
}

class _ChecklistAnalyticsScreenState extends State<ChecklistAnalyticsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AnalyticsCubit>().getChecklistAnalytics();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AnalyticsCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.checklistAnalytics),
      backgroundColor: AppColors.cTabBackground,
      body: RefreshIndicator(
        key: cubit.refreshKey,
        onRefresh: () => cubit.getChecklistAnalytics(refresh: true),
        child: BlocBuilder<AnalyticsCubit, AnalyticsState>(
          buildWhen: (_, state) {
            return state.maybeWhen(refresh: () => false, orElse: () => true);
          },
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => Center(child: LoadingWidget()),
              success: () => ValueListenableBuilder(
                valueListenable: cubit.checklistData,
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

  final ChecklistAnalytics data;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AnalyticsCubit>();

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TitleContainerWidget(
            title: context.strings.overview,
            content: _AnalyticsOverviewWidget(
              totalRemaining: data.totalChecklist,
              totalCompleted: data.totalDoneChecklist,
            ),
          ),
          SizedBox(height: 10),
          TitleContainerWidget(
            title: context.strings.status,
            subTitle: '${context.strings.totalTask}: ${data.totalChecklist}',
            infoButton: true,
            content: _AnalyticsStatusWidget(data: data.distinctStatus),
          ),
          SizedBox(height: 10),
          TitleContainerWidget(
            title: context.strings.priority,
            infoButton: true,
            content: _AnalyticsPriorityWidget(data: data.distinctPriority),
          ),
          SizedBox(height: 10),
          ValueListenableBuilder(
            valueListenable: cubit.epOverdue,
            builder: (context, snapshot, _) {
              return Column(
                children: [
                  _AnalyticsOverdueWidget(
                    data: data.overdueChecklist,
                    expanded: snapshot,
                  ),
                  ...data.overdueChecklist.length > 3
                      ? [
                          SizedBox(height: 10),
                          ShowMoreButtonWidget(
                            expanded: snapshot,
                            onPressed: () => cubit.epOverdue.value = !snapshot,
                          ),
                        ]
                      : [],
                ],
              );
            },
          ),
          SizedBox(height: 10),
          _AnalyticsWeeklyWidget(data: data.distinctWeek),
          SizedBox(height: 10),
          ValueListenableBuilder(
            valueListenable: cubit.epCategory,
            builder: (context, snapshot, _) {
              return Column(
                children: [
                  TitleContainerWidget(
                    title: context.strings.category,
                    infoButton: true,
                    content: _AnalyticsCategoryWidget(
                      data: data.distinctCategory,
                      expanded: snapshot,
                    ),
                  ),
                  ...data.distinctCategory.length > 3
                      ? [
                          SizedBox(height: 10),
                          ShowMoreButtonWidget(
                            expanded: snapshot,
                            onPressed: () => cubit.epCategory.value = !snapshot,
                          ),
                        ]
                      : [],
                ],
              );
            },
          ),
          SizedBox(height: 10),
          ValueListenableBuilder(
            valueListenable: cubit.epAssignee,
            builder: (context, snapshot, _) {
              return Column(
                children: [
                  _AnalyticsOwnerWidget(
                    data: data.distinctAssign,
                    expanded: snapshot,
                  ),
                  ...data.distinctAssign.length > 3
                      ? [
                          SizedBox(height: 10),
                          ShowMoreButtonWidget(
                            expanded: snapshot,
                            onPressed: () => cubit.epAssignee.value = !snapshot,
                          ),
                        ]
                      : [],
                ],
              );
            },
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

class _AnalyticsOverviewWidget extends StatelessWidget {
  const _AnalyticsOverviewWidget({
    required this.totalRemaining,
    required this.totalCompleted,
  });

  final int totalRemaining;
  final int totalCompleted;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _buildDataWidget(
            context,
            icon: AppIcons.icTotalInvited,
            title: context.strings.total,
            count: totalRemaining.toString(),
          ),
        ),
        Expanded(
          child: _buildDataWidget(
            context,
            icon: AppIcons.icTotalAttending,
            title: context.strings.done,
            count: totalCompleted.toString(),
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
            Text(
              '${count}',
              style: context.textStyles.textStyle24.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AnalyticsStatusWidget extends StatelessWidget {
  const _AnalyticsStatusWidget({required this.data});

  final List<ChecklistAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final tasks = TaskStatus.values.map((element) {
      return data.firstWhereOrNull((e) => e.status == element) ??
          ChecklistAnalyticsCount(name: element.name, status: element);
    });

    final items = tasks.map((e) {
      final status = e.status?.when(
        toDo: () => context.strings.todo,
        inProgress: () => context.strings.inProgress,
        done: () => context.strings.done,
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

class _AnalyticsPriorityWidget extends StatelessWidget {
  const _AnalyticsPriorityWidget({required this.data});

  final List<ChecklistAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final tasks = TaskPriority.values.map((element) {
      return data.firstWhereOrNull((e) => e.priority == element) ??
          ChecklistAnalyticsCount(name: element.name, priority: element);
    });

    final items = tasks.map((e) {
      final priority = e.priority?.when(
        low: () => context.strings.low,
        medium: () => context.strings.medium,
        high: () => context.strings.high,
      );

      return ChartData(
        value: e.count,
        label: priority ?? context.strings.notSelected,
      );
    }).toList();

    return DoughnutChartWidget(data: items, reverseColor: true);
  }
}

class _AnalyticsOverdueWidget extends StatelessWidget {
  const _AnalyticsOverdueWidget({required this.data, this.expanded = false});

  final List<ChecklistAnalyticsCount> data;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              '${context.strings.overdue} (${data.length})',
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 4),
            InfoIconWidget(size: 16),
            SizedBox(height: 10),
          ],
        ),
        SizedBox(height: 6),
        ListView.separated(
          itemCount: expanded ? data.length : min(3, data.length),
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          separatorBuilder: (_, _) => SizedBox(height: 10),
          itemBuilder: (context, index) {
            final item = data[index];
            final icon = CategoryIcon.fromName(item.categoryIcon);

            return ContainerWidget(
              background: Colors.white,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                        Text(
                          item.title,
                          style: context.textStyles.textStyle14,
                        ),
                        Text(
                          item.assignName.isNotEmpty
                              ? item.assignName
                              : context.strings.notAssigned,
                          style: context.textStyles.textStyle14.copyWith(
                            color: AppColors.cTextLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        context.strings.overdueBy,
                        style: context.textStyles.textStyle14.copyWith(
                          color: AppColors.cTextLight,
                        ),
                      ),
                      Text(
                        item.dueDate?.todMMMYy() ?? '-',
                        style: context.textStyles.textStyle14.copyWith(
                          color: AppColors.cTextLight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _AnalyticsWeeklyWidget extends StatelessWidget {
  const _AnalyticsWeeklyWidget({required this.data});

  final List<ChecklistAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AnalyticsCubit>();

    /*final items = data.map((e) {
      return MultiChartData(
        label: e.name,
        values: [
          ChartData(value: e.todoCount, label: context.strings.todo),
          ChartData(
            value: e.inProgressCount,
            label: context.strings.inProgress,
          ),
          ChartData(value: e.doneCount, label: context.strings.done),
        ],
      );
    }).toList();*/

    final items = [
      MultiChartData(
        label: context.strings.todo,
        values: data
            .map((e) => ChartData(value: e.todoCount, label: ''))
            .toList(),
      ),
      MultiChartData(
        label: context.strings.inProgress,
        values: data
            .map((e) => ChartData(value: e.inProgressCount, label: ''))
            .toList(),
      ),
      MultiChartData(
        label: context.strings.done,
        values: data
            .map((e) => ChartData(value: e.doneCount, label: ''))
            .toList(),
      ),
    ];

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
                        icon: InfoIconWidget(size: 16),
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
         /* BarChartMultiLevelWidget(data: items, reverseColor: true),*/
          LineChartWidget(data: items, reverseColor: true),
        ],
      ),
    );
  }
}

class _AnalyticsCategoryWidget extends StatelessWidget {
  const _AnalyticsCategoryWidget({required this.data, this.expanded = false});

  final List<ChecklistAnalyticsCount> data;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).primaryColor;

    return ListView.separated(
      itemCount: expanded ? data.length : min(3, data.length),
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
                        '${item.doneCount}/${item.totalCount}',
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
                    maxTotalValue: item.totalCount > 0 ? item.totalCount : 1,
                    barStyle: SegmentedBarStyle(
                      gap: 0.1,
                      size: 6,
                      padding: EdgeInsets.zero,
                      backgroundColor: color.getColorShade(10),
                    ),
                    segments: [
                      Segment(
                        value: item.doneCount,
                        color: color.getColorShade(1, totalShades: 3),
                      ),
                      Segment(
                        value: item.inProgressCount,
                        color: color.getColorShade(2, totalShades: 3),
                      ),
                      Segment(
                        value: item.todoCount,
                        color: color.getColorShade(3, totalShades: 3),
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

class _AnalyticsOwnerWidget extends StatelessWidget {
  const _AnalyticsOwnerWidget({required this.data, this.expanded = false});

  final List<ChecklistAnalyticsCount> data;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).primaryColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              '${context.strings.taskOwner} (${data.length})',
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 4),
            InfoIconWidget(size: 16),
            SizedBox(height: 10),
          ],
        ),
        SizedBox(height: 6),
        ListView.separated(
          itemCount: expanded ? data.length : min(3, data.length),
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          separatorBuilder: (_, _) => SizedBox(height: 10),
          itemBuilder: (context, index) {
            final item = data[index];

            final name = item.name.isNotEmpty
                ? item.name
                : context.strings.notAssigned;

            return ContainerWidget(
              background: Colors.white,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.cTabBackground,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      name.getShortName(),
                      style: context.textStyles.textStyle14.copyWith(
                        color: AppColors.cTextLight,
                        fontWeight: FontWeight.w500,
                      ),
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
                              name,
                              style: context.textStyles.textStyle14.copyWith(
                                height: 1,
                              ),
                            ),
                            Text(
                              '${item.doneCount}/${item.totalCount}',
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
                          maxTotalValue: item.totalCount > 0
                              ? item.totalCount
                              : 1,
                          barStyle: SegmentedBarStyle(
                            gap: 0.1,
                            size: 6,
                            padding: EdgeInsets.zero,
                            backgroundColor: color.getColorShade(10),
                          ),
                          segments: [
                            Segment(
                              value: item.doneCount,
                              color: color.getColorShade(1, totalShades: 3),
                            ),
                            Segment(
                              value: item.inProgressCount,
                              color: color.getColorShade(2, totalShades: 3),
                            ),
                            Segment(
                              value: item.todoCount,
                              color: color.getColorShade(3, totalShades: 3),
                            ),
                          ],
                        ),
                        SizedBox(height: 2),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
