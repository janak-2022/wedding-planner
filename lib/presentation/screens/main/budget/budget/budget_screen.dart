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
    _tabController = TabController(length: 4, vsync: this);
    context.read<BudgetCubit>().getBudgets();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    final tabs = [
      context.strings.status,
      context.strings.date,
      context.strings.category,
      context.strings.others,
    ];

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.budget),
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
            child: BlocBuilder<BudgetCubit, BudgetState>(
                builder: (context, state) {
                  return TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    physics: ClampingScrollPhysics(),
                    tabs: List.generate(tabs.length, (index) {
                      return Center(child: Tab(text: tabs[index]));
                    }),
                    onTap: (index) {
                      if (state.isLoading || state.isRefreshing) {
                        _tabController?.index =
                            _tabController?.previousIndex ?? 0;
                      } else {
                        cubit.currentPage.value = index;
                        cubit.getBudgets();
                      }
                    },
                  );
                }
            ),
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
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
