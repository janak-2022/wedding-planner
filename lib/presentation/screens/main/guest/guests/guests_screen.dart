import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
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
    context.read<GuestsCubit>().getGuests(context, _tabController?.index ?? 0);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  Future<void> _pickContact(BuildContext context) async {
    final picker = FlutterNativeContactPicker();
    final contact = await picker.selectContact();
    if (contact != null) {
      final firstName = _getFirstName(contact.fullName ?? '');
      final lastName = _getLastName(contact.fullName ?? '');

      final result = await CreateGuestRoutes(
        firstName: firstName,
        lastName: lastName,
      ).push<bool>(context);

      if (result == true) {
        final index = _tabController?.index ?? 0;
        context.read<GuestsCubit>().getGuests(context, index);
      }
    }
  }

  String _getFirstName(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    return parts.isNotEmpty ? parts.first : '';
  }

  String _getLastName(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return parts.last;
    }
    return '';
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
        onFilterMenuTap: () {
          //_showMenuDialog(context);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _pickContact(context),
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
                      cubit.getGuests(context, index);
                    }
                  },
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    TabStatusWidget(),
                    TabTableWidget(),
                    TabMenuWidget(),
                    TabRelationshipWidget(),
                    TabAccommodationWidget(),
                  ],
                ),
              ),
            ],
          );
        },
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
