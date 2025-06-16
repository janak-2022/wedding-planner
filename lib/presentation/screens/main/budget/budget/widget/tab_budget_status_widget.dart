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
        buildWhen: (_, state) =>
            state.maybeWhen(
              loading: () => cubit.status.value.isEmpty,
              refresh: () => false,
              orElse: () => true,
            ),
        builder: (context, state) {
          return state.maybeWhen(
            success: () =>
                ValueListenableBuilder(
                  valueListenable: cubit.status,
                  builder: (_, snapshot, _) {
                    final counts = snapshot.reversed.toList();
                    final items = snapshot.expand((e) => e.budgets).toList();

                    return ListView(
                      padding: EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      children: [
                        CountHeaderWidget(
                          isEdit: true,
                          title: context.strings.totalBudget,
                          items: List.generate(counts.length, (index) {
                            final status = TaskStatus.fromString(
                              counts[index].status ?? "",
                            );

                            return CountData(
                              count: counts[index].totalAllocated.toInt(),
                              name: status?.localizedValue(context) ?? '',
                            );
                          }),
                        ),
                        SizedBox(height: 16),
                        _BudgetContentWidget(items: snapshot,
                            onTap: (_) {},
                            onSelect: (_, __) {}),
                      ],
                    );
                  },
                ),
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
    throw ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (_, index) {
        final item = items[index];

        final status = TaskStatus.fromString(item.status ?? "");

        return BudgetStatusCollapsibleWidget(
          key: ValueKey(item.status),
          title: "${status?.localizedValue(context) ?? ''} (${item
              .totalAllocated}€)",
          content: _BudgetWidget(
            items: item.budgets,
            onTap: (_, _) {},
          ),
        );
      },
      separatorBuilder: (_, __) => SizedBox(height: 10),
    );
  }
}

class _BudgetWidget extends StatelessWidget {
  const _BudgetWidget({required this.items, required this.onTap});

  final List<Budget> items;
  final void Function(Checklist item, int index) onTap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 16, top: 10),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) {
        return Divider(height: 10, color: Colors.transparent);
      },
      itemBuilder: (context, index) {
        final item = items[index];

        return _CheckInfoWidget(
          item: item,
        );
      },
    );
  }
}

class _CheckInfoWidget extends StatelessWidget {
  const _CheckInfoWidget({required this.item});

  final Budget item;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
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
                '18 Nov 23',
                style: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextLight,
                  height: 1,
                ),
              ),
              SizedBox(width: 5),
              Spacer(),
              Text(
                '${item.totalPaid}/${item.totalPayment}€',
                style: context.textStyles.textStyle12.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
