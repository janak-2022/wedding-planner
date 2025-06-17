import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    context.read<BudgetCubit>().getBudgets();
  }

  Future<void> _onMenuChanged(BuildContext context, MenuType type) async {
    final cubit = context.read<BudgetCubit>();
    switch (type) {
      case MenuType.sortFilter:
        cubit.openSortFilterDialog(context);
        break;
      case MenuType.analytics:
        BudgetAnalyticsRoutes().push<void>(context);
        break;
      case MenuType.select:
        cubit.selection.value = true;
        MoveDeleteAlertManager.instance.showMoveDeleteDialog(
          context,
          onActionSelected: (action) {
            if (action == context.strings.moveToButton) {
              if (cubit.getBudgetIds().isNotEmpty) {
                cubit.onMoveBudgets(context);
              } else {
                context.strings.erMoveBudgetSelect.showToast();
              }
            } else if (action == context.strings.delete) {
              if (cubit.getBudgetIds().isNotEmpty) {
                cubit.onDeleteBudgets(context);
              } else {
                context.strings.erDeleteBudgetSelect.showToast();
              }
            }
          },
        );
        break;
      case MenuType.search:
        SearchBudgetRoute().push<bool>(context);
        break;
      case MenuType.export:
        final result = await showExportFileAlert(context);
        if (result != null) {
          cubit.onExportBudgets(context, result);
        }
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    final tabs = [
      context.strings.status,
      context.strings.date,
      context.strings.category,
    ];

    return ValueListenableBuilder(
      valueListenable: cubit.selection,
      builder: (context, snapshot, _) {
        return ValueListenableBuilder(
          valueListenable: cubit.count,
          builder: (context, count, child) {
            return ScaffoldWidget(
              appBar: AppBarWidget(
                title: snapshot
                    ? '${context.strings.selected} ($count)'
                    : context.strings.budget,
                onFilter: snapshot
                    ? null
                    : (type) => _onMenuChanged(context, type),
                onClose: !snapshot
                    ? null
                    : () {
                        MoveDeleteAlertManager.instance.close();
                        cubit.onClearSelection();
                      },
              ),
              floatingActionButton: snapshot
                  ? null
                  : FloatingActionButton(
                      child: const Icon(Icons.add),
                      heroTag: context.strings.budget,
                      onPressed: () async =>
                          await CreateExpenseRoute().push<bool>(context),
                    ),
              body: Column(
                children: [
                  BlocBuilder<BudgetCubit, BudgetState>(
                    builder: (context, state) {
                      return Container(
                        height: kToolbarHeight - 15,
                        decoration: BoxDecoration(
                          color: AppColors.cTabBackground,
                        ),
                        child: TabBar(
                          controller: _tabController,
                          tabAlignment: TabAlignment.fill,
                          tabs: tabs.map((label) => Tab(text: label)).toList(),
                          onTap: (index) {
                            if (state.isLoading || state.isRefreshing) {
                              _tabController?.index =
                                  _tabController?.previousIndex ?? 0;
                            } else {
                              cubit.currentPage.value = index;
                              cubit.getBudgets();
                            }
                            cubit.onUpdateCounter();
                          },
                        ),
                      );
                    },
                  ),

                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        TabBudgetStatusWidget(),
                        TabBudgetDateWidget(),
                        TabBudgetCategoryWidget(),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
