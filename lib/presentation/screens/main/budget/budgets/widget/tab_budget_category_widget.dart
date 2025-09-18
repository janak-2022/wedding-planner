import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class TabBudgetCategoryWidget extends BaseTabContainerWidget {
  const TabBudgetCategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    return RefreshIndicator(
      key: cubit.categoryRefreshKey,
      onRefresh: () async =>
          await cubit.getBudgets(tab: BudgetTabs.category, refresh: true),
      child: BlocBuilder<BudgetCubit, BudgetState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.categories.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            success: () => ValueListenableBuilder(
              valueListenable: cubit.categories,
              builder: (_, snapshot, _) {
                return ListView(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  children: [
                    _CountsHeaderWidget(),
                    SizedBox(height: 16),
                    snapshot.isNotEmpty
                        ? _BudgetContentWidget(
                            items: snapshot,
                            onTap: (value) {
                              //cubit.onCreateChecklistTap(context, id: value.id);
                            },
                            onSelect: (value, index) {
                              final items = [...snapshot]..[index] = value;
                              cubit.categories.value = items;
                              cubit.onUpdateCounter();
                            },
                          )
                        : Padding(
                            padding: const EdgeInsets.only(top: 100),
                            child: NoDataFoundWidget(
                              image: AppImages.imgNoBudgetData,
                              title: context.strings.noBudgetTitle,
                              description: context.strings.noBudgetDescription,
                            ),
                          ),
                    SizedBox(height: cubit.selection.value ? 80 : 70),
                  ],
                );
              },
            ),
            failed: (error) => Center(
              child: FirstPageErrorWidget(
                message: context.strings.erBudgetMessage,
                onRetry: () => cubit.init(),
              ),
            ),
            orElse: () => Center(child: LoadingWidget()),
          );
        },
      ),
    );
  }
}

class _CountsHeaderWidget extends StatelessWidget {
  const _CountsHeaderWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    return ProfileBuilderWidget(
      builder: (context, data) {
        return ValueListenableBuilder(
          valueListenable: cubit.counts,
          builder: (context, snapshot, _) {
            final counts = snapshot.getBudgetStatus(context);

            final total = data.wedding?.budget ?? 0;
            final utilized = counts.fold(0, (sum, e) => sum + e.count);
            final percentage = calculatePercentage(utilized, total);

            return CountHeaderWidget(
              suffix: data.getCurrency().symbol,
              title: total > 0
                  ? context.strings.totalBudget
                  : context.strings.addBudget,
              total:
                  '${utilized.toShortAmount()}/${total.toShortAmount()} ($percentage)',
              onEditTap: () =>
                  cubit.onUpdateBudget(context, data.wedding?.budget),
              items: List.generate(counts.length, (index) {
                return CountData(
                  count: counts[index].count,
                  name: counts[index].groupName,
                );
              }),
            );
          },
        );
      },
    );
  }
}

class _BudgetContentWidget extends StatelessWidget {
  const _BudgetContentWidget({
    required this.items,
    required this.onTap,
    required this.onSelect,
  });

  final List<BudgetGroup> items;
  final void Function(Budget item) onTap;
  final void Function(BudgetGroup item, int index) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(height: 10),
      itemBuilder: (_, index) {
        final group = items[index];

        return _CollapsibleSectionWidget(
          item: group,
          selectionWidget: cubit.selection.value
              ? Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: CheckboxWidget(
                    value: group.selected,
                    size: 20,
                    onChanged: (value) {
                      onSelect.call(group.toggleSelection(value), index);
                    },
                  ),
                )
              : SizedBox.shrink(),
          content: ListView.separated(
            itemCount: group.budgets.length,
            shrinkWrap: true,
            padding: EdgeInsets.only(left: 16, top: 10),
            physics: NeverScrollableScrollPhysics(),
            separatorBuilder: (_, _) => SizedBox(height: 10),
            itemBuilder: (context, i) {
              final item = group.budgets[i];

              return _BudgetCategoryWidget(
                item: item,
                onTap: (value) {
                  cubit.onCreateBudget(
                    context,
                    id: value.id,
                    title: item.title,
                  );
                },
                onSelect: (value) {
                  final items = [...group.budgets]..[i] = value;
                  onSelect.call(group.copyWith(budgets: items), index);
                },
              );
            },
          ),
        );
      },
    );
  }
}

class _CollapsibleSectionWidget extends StatefulWidget {
  const _CollapsibleSectionWidget({
    required this.content,
    required this.item,
    this.selectionWidget = const SizedBox.shrink(),
  });

  final Widget content;
  final BudgetGroup item;
  final Widget selectionWidget;

  @override
  State<_CollapsibleSectionWidget> createState() =>
      _CollapsibleSectionWidgetState();
}

class _CollapsibleSectionWidgetState extends State<_CollapsibleSectionWidget> {
  final _isExpanded = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _isExpanded.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final icon = CategoryIcon.fromName(widget.item.groupIcon);

    return ValueListenableBuilder(
      valueListenable: _isExpanded,
      builder: (context, snapshot, _) {
        final remaining =
            widget.item.totalAllocated - widget.item.totalUtilized;

        final color = Theme.of(context).primaryColor;

        final paid = widget.item.budgets
            .where((e) => e.status == BudgetStatus.paid)
            .length;

        final booked = widget.item.budgets
            .where((e) => e.status == BudgetStatus.paid)
            .length;

        final planning = widget.item.budgets
            .where((e) => e.status == BudgetStatus.paid)
            .length;

        return Column(
          children: [
            InkWell(
              onTap: () => _isExpanded.value = !snapshot,
              splashColor: Colors.transparent,
              child: ContainerWidget(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    widget.selectionWidget,
                    icon != null
                        ? CategoryIconWidget(icon: icon)
                        : SvgPicture.asset(AppIcons.icCategory),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.item.groupName.isNotEmpty
                                    ? widget.item.groupName
                                    : context.strings.others,
                                style: context.textStyles.textStyle16.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.cTextDark,
                                  height: 1,
                                ),
                              ),
                              Spacer(),
                              remaining > 0
                                  ? ColoredLabelWidget(
                                      text: "+${remaining}",
                                      background: color,
                                      foreground: Colors.white,
                                    )
                                  : SizedBox.shrink(),
                              const SizedBox(width: 8),
                              Transform.rotate(
                                angle: snapshot ? math.pi / 2 : -math.pi / 2,
                                child: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  size: 16,
                                  color: AppColors.cInputIcon,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          PrimerProgressBar(
                            showLegend: false,
                            maxTotalValue: paid + booked + planning,
                            barStyle: SegmentedBarStyle(
                              gap: 0.1,
                              size: 8,
                              padding: EdgeInsets.zero,
                            ),
                            segments: [
                              Segment(
                                value: paid,
                                color: color.getColorShade(1, totalShades: 3),
                              ),
                              Segment(
                                value: booked,
                                color: color.getColorShade(2, totalShades: 3),
                              ),
                              Segment(
                                value: planning,
                                color: color.getColorShade(3, totalShades: 3),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ProfileBuilderWidget(
                            builder: (context, data) {
                              final paid =
                                  '${widget.item.totalPaid}${data.getCurrency().symbol} ${context.strings.paid}';
                              final planned =
                                  '${widget.item.totalAllocated}${data.getCurrency().symbol} ${context.strings.planning}';

                              return Text(
                                '${context.strings.expenses} ${paid} / ${planned}',
                                style: context.textStyles.textStyle14.copyWith(
                                  color: AppColors.cTextLight,
                                  height: 1,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 100),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: snapshot ? widget.content : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}

class _BudgetCategoryWidget extends StatelessWidget {
  const _BudgetCategoryWidget({
    required this.item,
    required this.onTap,
    required this.onSelect,
  });

  final Budget item;
  final void Function(Budget item) onTap;
  final void Function(Budget item) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    return InkWell(
      splashColor: Colors.transparent,
      onTap: () {
        if (cubit.selection.value) {
          onSelect.call(item.copyWith(selected: !item.selected));
        } else {
          onTap.call(item);
        }
      },
      child: ContainerWidget(
        child: Row(
          children: [
            cubit.selection.value
                ? Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: CheckboxWidget(
                      value: item.selected,
                      size: 20,
                      onChanged: (value) {
                        onSelect.call(item.copyWith(selected: value));
                      },
                    ),
                  )
                : SizedBox.shrink(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        item.title,
                        style: context.textStyles.textStyle14.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                      Spacer(),
                      item.isOverdue
                          ? ColoredLabelWidget(text: context.strings.overdue)
                          : SizedBox.shrink(),
                      SizedBox(width: 8),
                      item.status.when(
                        paid: () => ColoredLabelWidget(
                          text: context.strings.paid,
                          background: Theme.of(context).primaryColor,
                          foreground: Colors.white,
                        ),
                        booked: () => ColoredLabelWidget(
                          text: context.strings.pending,
                          background: Theme.of(
                            context,
                          ).primaryColor.withAlpha(100),
                          foreground: Theme.of(context).primaryColorDark,
                        ),
                        planning: () => ColoredLabelWidget(
                          text: context.strings.pending,
                          background: Theme.of(
                            context,
                          ).primaryColor.withAlpha(100),
                          foreground: Theme.of(context).primaryColorDark,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        item.date?.todMMMYy() ?? '',
                        style: context.textStyles.textStyle14.copyWith(
                          color: AppColors.cTextLight,
                          height: 1,
                        ),
                      ),
                      SizedBox(width: 5),
                      Spacer(),
                      Text(
                        '${item.totalPaid} / ${item.totalUtilized}',
                        style: context.textStyles.textStyle12.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      CurrencyIconWidget(size: 12, color: AppColors.cTextDark),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
