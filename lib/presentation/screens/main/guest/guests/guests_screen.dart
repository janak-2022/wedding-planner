import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestsScreen extends StatefulWidget {
  const GuestsScreen({super.key});

  @override
  State<GuestsScreen> createState() => _GuestListScreenState();
}

class _GuestListScreenState extends State<GuestsScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    context.read<GuestsCubit>().getGuests(context);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  void _onMenuChanged(BuildContext context, MenuType type) {
    switch (type) {
      case MenuType.sortFilter:
        showFixedHeightBottomSheetDialog<bool>(
          context,
          child: GuestSortFilterWidget(),
          isDraggable: true,
          fixedHeight: MediaQuery.of(context).size.height * 0.9
        );
        break;
      case MenuType.analytics:
        GuestAnalyticsRoutes().push<void>(context);
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    final tabs = [
      context.strings.status,
      context.strings.table,
      context.strings.menu,
      context.strings.relationship,
      context.strings.accommodation,
    ];

    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.guestList,
        onFilter: (type) => _onMenuChanged(context, type),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => cubit.onCreateGuestTap(context),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<GuestsCubit, GuestsState>(
        builder: (context, state) {
          return Column(
            children: [
              Container(
                height: kToolbarHeight - 15,
                decoration: BoxDecoration(color: AppColors.cTabBackground),
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  physics: ClampingScrollPhysics(),
                  tabs: List.generate(tabs.length, (index) {
                    return Center(child: Tab(text: tabs[index]));
                  }),
                  onTap: (index) {
                    if (state.isLoading) {
                      _tabController?.index =
                          _tabController?.previousIndex ?? 0;
                    } else {
                      cubit.currentPage.value = index;
                      cubit.getGuests(context);
                    }
                  },
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    TabGuestStatusWidget(),
                    TabGuestTableWidget(),
                    TabGuestMenuWidget(),
                    TabGuestRelationshipWidget(),
                    TabGuestAccommodationWidget(),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
