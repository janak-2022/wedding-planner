import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestsScreen extends StatefulWidget {
  const GuestsScreen({super.key});

  @override
  State<GuestsScreen> createState() => _GuestListScreenState();
}

class _GuestListScreenState extends State<GuestsScreen>
    with SingleTickerProviderStateMixin {
  TabController? tabController;

  final List<String> _tabs = ['Status', 'Table', 'Menu', 'Relationship'];

  final Map<String, bool> _expandedSections = {
    'To Invite': false,
    'Invited': false,
    'Declined': true,
    'Attending': false,
  };

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      context.strings.status,
      context.strings.table,
      context.strings.menu,
      context.strings.relationship,
    ];

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.guestList),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Container(
            height: kToolbarHeight - 8.0,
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
          const GuestCounterWidget(),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                TabStatusWidget(),
                TabTableWidget(),
                TabMenuWidget(),
                TabRelationshipWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
