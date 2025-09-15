import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabBudgetDateWidget extends BaseTabContainerWidget {
  const TabBudgetDateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    return RefreshIndicator(
      key: cubit.dateRefreshKey,
      onRefresh: () async =>
          await cubit.getBudgets(tab: BudgetTabs.date, refresh: true),
      child: BlocBuilder<BudgetCubit, BudgetState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.dates.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            success: () => ValueListenableBuilder(
              valueListenable: cubit.dates,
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
                              cubit.onCreateBudget(
                                context,
                                id: value.id,
                                title: value.title,
                              );
                            },
                            onSelect: (value, index) {
                              final items = [...snapshot]..[index] = value;
                              cubit.dates.value = items;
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

              return _BudgetDateWidget(
                item: item,
                onTap: (value) => onTap.call(value),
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
    return ValueListenableBuilder(
      valueListenable: _isExpanded,
      builder: (context, snapshot, _) {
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
                    ThemeIconWidget(icon: AppIcons.icCalenderFill),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.item.groupName,
                                style: context.textStyles.textStyle16.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.cTextDark,
                                  height: 1,
                                ),
                              ),
                              const SizedBox(width: 6),
                              InfoIconWidget(size: 16),
                              Spacer(),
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
                          Text(
                            '${widget.item.paidCount}/${widget.item.count} ${context.strings.completed}',
                            style: context.textStyles.textStyle14.copyWith(
                              color: AppColors.cTextLight,
                              height: 1,
                            ),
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

class _BudgetDateWidget extends StatelessWidget {
  const _BudgetDateWidget({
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
                      item.payment?.status?.when(
                            paid: () => Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: ColoredLabelWidget(
                                text: context.strings.paid,
                                background: Theme.of(context).primaryColor,
                                foreground: Colors.white,
                              ),
                            ),
                            pending: () => Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: ColoredLabelWidget(
                                text: context.strings.pending,
                                background: Theme.of(
                                  context,
                                ).primaryColor.withAlpha(100),
                                foreground: Theme.of(context).primaryColorDark,
                              ),
                            ),
                          ) ??
                          SizedBox.shrink(),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        (item.payment?.paidDate ?? item.payment?.dueDate)
                                ?.todMMMYy() ??
                            '',
                        style: context.textStyles.textStyle14.copyWith(
                          color: AppColors.cTextLight,
                          height: 1,
                        ),
                      ),
                      SizedBox(width: 5),
                      Spacer(),
                      Text(
                        '${item.payment?.amount} / ${item.totalUtilized}',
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
