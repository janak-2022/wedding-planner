import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestsScreen extends StatefulWidget {
  const GuestsScreen({super.key});

  @override
  State<GuestsScreen> createState() => _GuestListScreenState();
}

class _GuestListScreenState extends State<GuestsScreen>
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
      context.strings.table,
      context.strings.menu,
      context.strings.relationship,
    ];

    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.guestList,
        actions: [
          IconButton(
            onPressed: () {
              _showMenuDialog(context);
            },
            icon: SvgPicture.asset(AppIcons.icBottomMenu),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          AddGuestRoutes().push<bool>(context);
        },
        child: const Icon(Icons.add),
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

  Future<void> _showMenuDialog(BuildContext context) async {
    final result = await showBottomSheetDialog<MenuType>(
      context,
      child: MenuBottomSheet(),
      isDraggable: false,
      isDismissible: false,
    );

    switch (result) {
      case MenuType.sortFilter:
        {
          _showSortFilterDialog(context);
        }
      case MenuType.analytics:
        {
          context.strings.analytics.showToast();
        }
      case MenuType.select:
        {
          context.strings.select.showToast();
        }
      case MenuType.search:
        {
          context.strings.search.showToast();
        }
      case MenuType.export:
        {
          context.strings.export.showToast();
        }
      default:
        {}
    }
  }

  Future<void> _showSortFilterDialog(BuildContext context) async {
    showBottomSheetDialog<bool>(context, child: SortFilterGuestWidget());
  }
}
