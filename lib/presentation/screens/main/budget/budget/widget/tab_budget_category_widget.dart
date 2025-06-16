import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabBudgetCategoryWidget extends StatelessWidget {
  const TabBudgetCategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    return RefreshIndicator(
      key: cubit.categoryRefreshKey,
      onRefresh: () => cubit.getBudgets(refresh: true),
      child: BlocBuilder<BudgetCubit, BudgetState>(
          buildWhen: (_, state) =>
              state.maybeWhen(
                loading: () => cubit.categories.value.isEmpty,
                refresh: () => false,
                orElse: () => true,
              ),
          builder: (context, state) {
            return state.maybeWhen(
                success: () =>
                    ValueListenableBuilder(
                        valueListenable: cubit.categories,
                        builder: (_, snapshot, _) {
                          final items = snapshot
                              .expand((e) => e.budgets)
                              .toList();

                          return ListView(
                            padding: EdgeInsets.symmetric(
                                vertical: 20, horizontal: 20),
                            children: [
                              CountHeaderWidget(
                                isEdit: true,
                                title: context.strings.totalBudget,
                                items: [
                                  CountData(count: 1000,
                                      name: context.strings.paid),
                                  CountData(count: 1200,
                                      name: context.strings.planned),
                                  CountData(count: 500,
                                      name: context.strings.remaining),
                                ],
                              ),
                              SizedBox(height: 16),
                              BudgetCategoryCollapsibleWidget(
                                content: _BudgetCategoryRowWidget(count: 3),
                              ),
                              SizedBox(height: 10),
                              BudgetCategoryCollapsibleWidget(
                                content: _BudgetCategoryRowWidget(count: 3),
                              ),
                              SizedBox(height: 10),
                              BudgetCategoryCollapsibleWidget(
                                content: _BudgetCategoryRowWidget(count: 3),
                              ),
                            ],
                          );
                        }
                    ),
                orElse: () => Center(child: LoadingWidget())
            );
          }
      ),
    );
  }
}

class _BudgetCategoryRowWidget extends StatelessWidget {
  const _BudgetCategoryRowWidget({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: count,
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 16, top: 10),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (context, inex) {
        return Divider(height: 10, color: Colors.transparent);
      },
      itemBuilder: (context, index) {
        return _BudgetCategoryWidget();
      },
    );
  }
}

class _BudgetCategoryWidget extends StatelessWidget {
  const _BudgetCategoryWidget();

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Bridal Dress',
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              SizedBox(width: 8),
              ColoredLabelWidget(text: "Overdue"),
              Spacer(),
              ColoredLabelWidget(
                text: "Paid",
                background: AppColors.pinkPrimarySwatch.shade500,
                foreground: Colors.white,
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text(
                '18 Apr 23',
                style: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextLight,
                  height: 1,
                ),
              ),
              SizedBox(width: 5),
              Spacer(),
              Text(
                '500/1.500€',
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
