import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabBudgetStatusWidget extends StatelessWidget {
  const TabBudgetStatusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    return RefreshIndicator(
      key: cubit.statusRefreshKey,
      onRefresh: () => cubit.getBudgets(refresh: true),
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
                final status = cubit.filter.value.status;

                final items = snapshot.where((e) {
                  if (status == null) return true;
                  return e.groupName == status.toJson();
                }).toList();

                return ListView(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  children: [
                    ProfileBuilderWidget(
                      builder: (BuildContext context, UserProfile data) {
                        return CountHeaderWidget(
                          suffix: data.getCurrency().symbol,
                          title: context.strings.totalBudget,
                          onEditTap: () =>
                              cubit.onUpdateBudget(context, snapshot),
                          items: List.generate(snapshot.length, (index) {
                            final status = BudgetStatus.fromString(
                              snapshot[index].groupName,
                            );

                            return CountData(
                              count: snapshot[index].totalAllocated,
                              name: status?.localizedValue(context) ?? '',
                            );
                          }),
                        );
                      },
                    ),
                    SizedBox(height: 16),
                    _BudgetContentWidget(
                      items: items,
                      onTap: (value) {
                        cubit.onCreateExpenseRouteTap(context, id: value.id, title: value.title);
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
                Text(
                  item.title,
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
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
                      '${item.totalPaid}/${item.budgetAllocated}€',
                      style: context.textStyles.textStyle12.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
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
