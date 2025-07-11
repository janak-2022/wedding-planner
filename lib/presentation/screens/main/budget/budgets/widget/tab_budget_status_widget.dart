import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabBudgetStatusWidget extends BaseTabContainerWidget {
  const TabBudgetStatusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    return RefreshIndicator(
      key: cubit.statusRefreshKey,
      onRefresh: () async =>
          await cubit.getBudgets(tab: BudgetTabs.status, refresh: true),
      child: BlocBuilder<BudgetCubit, BudgetState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.status.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            success: () => ValueListenableBuilder(
              valueListenable: cubit.status,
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
                              final index = snapshot.indexWhere(
                                (e) => e.groupName == value.groupName,
                              );

                              if (index >= 0) {
                                final data = [...snapshot]..[index] = value;
                                cubit.status.value = data;
                                cubit.onUpdateCounter();
                              }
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
            failed: (error) {
              return Center(
                child: NoDataFoundWidget(
                  image: AppImages.imgNoBudgetData,
                  title: context.strings.noBudgetTitle,
                  description: context.strings.noBudgetDescription,
                ),
              );
            },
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
        final item = items[index];

        final status = BudgetStatus.fromString(item.groupName);

        return ProfileBuilderWidget(
          builder: (context, data) {
            return CollapsibleSectionWidget(
              key: ValueKey(item.groupName),
              title: status?.localizedValue(context) ?? '',
              count: '${item.totalAllocated}${data.getCurrency().symbol}',
              selectionWidget: cubit.selection.value
                  ? Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: CheckboxWidget(
                        value: item.selected,
                        size: 20,
                        onChanged: (value) {
                          onSelect.call(item.toggleSelection(value), index);
                        },
                      ),
                    )
                  : SizedBox.shrink(),
              content: _BudgetWidget(
                items: item.budgets,
                onTap: (value, i) {
                  if (cubit.selection.value) {
                    final items = [...item.budgets]..[i] = value;
                    onSelect.call(item.copyWith(budgets: items), index);
                  } else {
                    onTap.call(value);
                  }
                },
              ),
            );
          },
        );
      },
    );
  }
}

class _BudgetWidget extends StatelessWidget {
  const _BudgetWidget({required this.items, required this.onTap});

  final List<Budget> items;
  final void Function(Budget item, int index) onTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 16, top: items.isNotEmpty ? 10 : 0),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, _) => SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = items[index];

        return InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            if (cubit.selection.value) {
              onTap.call(item.copyWith(selected: !item.selected), index);
            } else {
              onTap.call(item, index);
            }
          },
          child: _CheckInfoWidget(
            item: item,
            onSelect: (item) => onTap.call(item, index),
          ),
        );
      },
    );
  }
}

class _CheckInfoWidget extends StatelessWidget {
  const _CheckInfoWidget({required this.item, required this.onSelect});

  final Budget item;
  final void Function(Budget item) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    return ContainerWidget(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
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
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      item.date?.todMMMYyyy() ?? '',
                      style: context.textStyles.textStyle14.copyWith(
                        color: AppColors.cTextLight,
                        height: 1,
                      ),
                    ),
                    SizedBox(width: 5),
                    Spacer(),
                    Text(
                      '${item.totalPaid} / ${item.budgetAllocated}',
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
    );
  }
}
