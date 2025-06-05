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
        onFilter: (type) {
          switch (type) {
            case MenuType.sortFilter:
              _showSortFilterDialog(context);
              break;
            default:
              break;
          }
        },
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

  Future<void> _showSortFilterDialog(BuildContext context) async {
    showBottomSheetDialog<bool>(
      context,
      child: GuestSortFilterWidget(),
      isDraggable: false,
      isScrollControlled: false,
    );
  }
}
