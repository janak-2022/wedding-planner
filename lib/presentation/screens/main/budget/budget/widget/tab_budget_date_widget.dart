import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabBudgetDateWidget extends StatelessWidget {
  const TabBudgetDateWidget({super.key});

  int _countStatus(Iterable<Budget> items, BudgetStatus status) {
    final data = items.where((e) => e.status == status).toList();
    return data.fold(0.0, (double p, c) => p + c.totalPayment).toInt();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    return RefreshIndicator(
      key: cubit.dateRefreshKey,
      onRefresh: () => cubit.getBudgets(refresh: true),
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
                final items = snapshot.expand((e) => e.budgets).toList();

                return ListView(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  children: [
                    ProfileBuilderWidget(
                      builder: (BuildContext context, UserProfile data) {
                        return CountHeaderWidget(
                          suffix: data.getCurrency().symbol,
                          title: context.strings.totalTasks,
                          onEditTap: () {},
                          items: [
                            CountData(
                              count: _countStatus(items, BudgetStatus.paid),
                              name: context.strings.paid,
                            ),
                            CountData(
                              count: _countStatus(items, BudgetStatus.booked),
                              name: context.strings.planned,
                            ),
                            CountData(
                              count: _countStatus(items, BudgetStatus.planning),
                              name: context.strings.remaining,
                            ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: 16),
                    BudgetDateCollapsibleWidget(
                      content: _BudgetDateRowWidget(count: 3),
                    ),
                    SizedBox(height: 10),
                    BudgetDateCollapsibleWidget(
                      content: _BudgetDateRowWidget(count: 3),
                    ),
                    SizedBox(height: 10),
                    BudgetDateCollapsibleWidget(
                      content: _BudgetDateRowWidget(count: 3),
                    ),
                    SizedBox(height: cubit.selection.value ? 80 : 70),
                  ],
                );
              },
            ),
            orElse: () => Center(child: LoadingWidget()),
          );
        },
      ),
    );
    ;
  }
}

class _BudgetDateRowWidget extends StatelessWidget {
  const _BudgetDateRowWidget({required this.count});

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
        return _BudgetDateWidget();
      },
    );
  }
}

class _BudgetDateWidget extends StatelessWidget {
  const _BudgetDateWidget();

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
