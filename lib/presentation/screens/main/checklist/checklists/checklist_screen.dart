import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen>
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
      appBar: AppBarWidget(
        title: context.strings.checklist,
        onFilter: (type) {
          switch (type) {
            case MenuType.sortFilter:
              context.strings.sortAndFilter.showToast();
              break;
            default:
              break;
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        heroTag: context.strings.checklist,
        onPressed: () async {
          await CreateChecklistRoute().push<bool>(context);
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
              physics: const NeverScrollableScrollPhysics(),
              children: [
                TabChecklistStatusWidget(),
                TabChecklistDateWidget(),
                TabChecklistCategoryWidget(),
                TabChecklistOtherWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
