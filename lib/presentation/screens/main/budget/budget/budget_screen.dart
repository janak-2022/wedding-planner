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
  TabController? tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }

  Future<void> _onMenuChanged(BuildContext context, MenuType type) async {
    final cubit = context.read<BudgetCubit>();
    switch (type) {
      /*case MenuType.sortFilter:
        cubit.openSortFilterDialog(context);
        break;*/
      case MenuType.analytics:
        BudgetAnalyticsRoutes().push<void>(context);
        break;
      /*  case MenuType.select:
        cubit.selection.value = true;
        MoveDeleteAlertManager.instance.showMoveDeleteDialog(
          context,
          onActionSelected: (action) {
            if (action == context.strings.moveToButton) {
              if (cubit
                  .getTaskIds()
                  .isNotEmpty) {
                cubit.onMoveTasks(context);
              } else {
                context.strings.erMoveGuestSelect.showToast();
              }
            } else if (action == context.strings.delete) {
              if (cubit
                  .getTaskIds()
                  .isNotEmpty) {
                cubit.onDeleteTasks(context);
              } else {
                context.strings.erMoveGuestSelect.showToast();
              }
            }
          },
        );
        break;
      case MenuType.search:
        SearchChecklistRoute().push<bool>(context);
        break;
      case MenuType.export:
        final result = await showExportFileAlert(context);
        if (result != null) {
          cubit.onExportTasks(context, result);
        }*/
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      context.strings.status,
      context.strings.date,
      context.strings.category,
      context.strings.others,
    ];

    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.budget,
        onFilter: (type) => _onMenuChanged(context, type),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        heroTag: context.strings.budget,
        onPressed: () async {
          await CreateExpenseRoute().push<bool>(context);
        },
      ),
      body: Column(
        children: [
          Container(
            height: kToolbarHeight - 15,
            decoration: BoxDecoration(color: AppColors.cTabBackground),
            child: TabBar(
              controller: tabController,
              isScrollable: true,
              physics: ClampingScrollPhysics(),
              labelPadding: EdgeInsets.symmetric(horizontal: 32),
              tabs: tabs.map((label) => Tab(text: label)).toList(),
            ),
          ),

          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                TabBudgetStatusWidget(),
                TabBudgetDateWidget(),
                TabBudgetCategoryWidget(),
                TabBudgetOtherWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
