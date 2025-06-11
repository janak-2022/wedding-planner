import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    context.read<ChecklistCubit>().getChecklists();
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  Future<void> _onMenuChanged(BuildContext context, MenuType type) async {
    final cubit = context.read<ChecklistCubit>();
    switch (type) {
      case MenuType.sortFilter:
        //cubit.openSortFilterDialog(context);
        break;
      case MenuType.analytics:
        GuestAnalyticsRoutes().push<void>(context);
        break;
      case MenuType.select:
        cubit.selection.value = true;
        MoveDeleteAlertManager.instance.showMoveDeleteDialog(
          context,
          onActionSelected: (action) {
            if (action == context.strings.moveToButton) {
              // cubit.onMoveGuests(context);
            } else if (action == context.strings.delete) {
              //cubit.onDeleteGuests(context);
            }
          },
        );
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

    final tabs = [
      context.strings.status,
      context.strings.date,
      context.strings.category,
      context.strings.others,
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
                    : context.strings.guestList,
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
                      heroTag: context.strings.checklist,
                      onPressed: () => cubit.onCreateChecklistTap(context),
                    ),
              body: child ?? SizedBox.shrink(),
            );
          },
          child: Column(
            children: [
              BlocBuilder<ChecklistCubit, ChecklistState>(
                builder: (context, state) {
                  return Container(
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
                        if (state.isLoading || state.isRefreshing) {
                          _tabController?.index =
                              _tabController?.previousIndex ?? 0;
                        } else {
                          cubit.currentPage.value = index;
                          cubit.getChecklists();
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
      },
    );
  }
}
