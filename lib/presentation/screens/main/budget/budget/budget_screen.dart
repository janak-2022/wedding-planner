import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

  @override
  Widget build(BuildContext context) {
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
            child: TabBar(
              controller: tabController,
              isScrollable: true,
              physics: ClampingScrollPhysics(),
              tabs: List.generate(tabs.length, (index) {
                return Center(child: Tab(text: tabs[index]));
              }),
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
