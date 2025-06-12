import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:showcaseview/showcaseview.dart';

class GuestsScreen extends StatefulWidget {
  const GuestsScreen({super.key});

  @override
  State<GuestsScreen> createState() => _GuestListScreenState();
}

class _GuestListScreenState extends State<GuestsScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  final GlobalKey statusKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    final cubit = context.read<GuestsCubit>();
    _tabController = TabController(length: 5, vsync: this);
    cubit.getGuests();

    // WidgetsBinding.instance.addPostFrameCallback(
    //   (_) => ShowCaseWidget.of(context).startShowCase([statusKey]),
    // );
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  Future<void> _onMenuChanged(BuildContext context, MenuType type) async {
    final cubit = context.read<GuestsCubit>();

    switch (type) {
      case MenuType.sortFilter:
        cubit.openSortFilterDialog(context);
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
              if (cubit.getGuestIds().isNotEmpty) {
                cubit.onMoveGuests(context);
              } else {
                context.strings.erMoveGuestSelect.showToast();
              }
            } else if (action == context.strings.delete) {
              if (cubit.getGuestIds().isNotEmpty) {
                cubit.onDeleteGuests(context);
              } else {
                context.strings.erDeleteGuestSelect.showToast();
              }
            }
          },
        );
        break;
      case MenuType.export:
        cubit.onExportGuests(context);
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

    return ShowCaseWidget(
      builder: (context) => Builder(
        builder: (context) {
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
                            heroTag: context.strings.guestList,
                            onPressed: () => cubit.onCreateGuestTap(context),
                          ),
                    body: child ?? SizedBox.shrink(),
                  );
                },
                child: Column(
                  children: [
                    BlocBuilder<GuestsCubit, GuestsState>(
                      builder: (context, state) {
                        return Container(
                          height: kToolbarHeight - 15,
                          decoration: BoxDecoration(
                            color: AppColors.cTabBackground,
                          ),
                          child: TabBar(
                            controller: _tabController,
                            isScrollable: true,
                            physics: ClampingScrollPhysics(),
                            tabs: List.generate(tabs.length, (index) {
                              return Showcase.withWidget(
                                key: index == 0 ? statusKey : GlobalKey(),
                                // textColor: Colors.red,
                                // title: context.strings.status,
                                // description:
                                //     context.strings.tutorialGuestStatus,
                                // targetPadding: const EdgeInsets.all(5),
                                // tooltipPadding: const EdgeInsets.all(8),
                                width: null,
                                height: 50,
                                container: TutorialContentWidget(
                                  title: context.strings.status,
                                  description:
                                      context.strings.tutorialGuestStatus,
                                ),
                                child: Center(child: Tab(text: tabs[index])),
                              );
                            }),
                            onTap: (index) {
                              if (state.isLoading || state.isRefreshing) {
                                _tabController?.index =
                                    _tabController?.previousIndex ?? 0;
                              } else {
                                cubit.currentPage.value = index;
                                cubit.getGuests();
                              }
                              cubit.onUpdateCounter();
                            },
                          ),
                        );
                      },
                    ),
                    _GuestFilterWidget(),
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
                    SizedBox(height: 0),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
    // return ValueListenableBuilder(
    //   valueListenable: cubit.selection,
    //   builder: (context, snapshot, _) {
    //     return ValueListenableBuilder(
    //       valueListenable: cubit.count,
    //       builder: (context, count, child) {
    //         return ScaffoldWidget(
    //           appBar: AppBarWidget(
    //             title: snapshot
    //                 ? '${context.strings.selected} ($count)'
    //                 : context.strings.guestList,
    //             onFilter: snapshot
    //                 ? null
    //                 : (type) => _onMenuChanged(context, type),
    //             onClose: !snapshot
    //                 ? null
    //                 : () {
    //                     MoveDeleteAlertManager.instance.close();
    //                     cubit.onClearSelection();
    //                   },
    //           ),
    //           floatingActionButton: snapshot
    //               ? null
    //               : FloatingActionButton(
    //                   child: const Icon(Icons.add),
    //                   heroTag: context.strings.guestList,
    //                   onPressed: () => cubit.onCreateGuestTap(context),
    //                 ),
    //           body: child ?? SizedBox.shrink(),
    //         );
    //       },
    //       child: Column(
    //         children: [
    //           BlocBuilder<GuestsCubit, GuestsState>(
    //             builder: (context, state) {
    //               return Container(
    //                 height: kToolbarHeight - 15,
    //                 decoration: BoxDecoration(color: AppColors.cTabBackground),
    //                 child: TabBar(
    //                   controller: _tabController,
    //                   isScrollable: true,
    //                   physics: ClampingScrollPhysics(),
    //                   tabs: List.generate(tabs.length, (index) {
    //                     return Center(child: Tab(text: tabs[index]));
    //                   }),
    //                   onTap: (index) {
    //                     if (state.isLoading || state.isRefreshing) {
    //                       _tabController?.index =
    //                           _tabController?.previousIndex ?? 0;
    //                     } else {
    //                       cubit.currentPage.value = index;
    //                       cubit.getGuests();
    //                     }
    //                     cubit.onUpdateCounter();
    //                   },
    //                 ),
    //               );
    //             },
    //           ),
    //           _GuestFilterWidget(),
    //           Expanded(
    //             child: TabBarView(
    //               controller: _tabController,
    //               physics: const NeverScrollableScrollPhysics(),
    //               children: [
    //                 TabGuestStatusWidget(),
    //                 TabGuestTableWidget(),
    //                 TabGuestMenuWidget(),
    //                 TabGuestRelationshipWidget(),
    //                 TabGuestAccommodationWidget(),
    //               ],
    //             ),
    //           ),
    //         ],
    //       ),
    //     );
    //   },
    // );
  }
}

class _GuestFilterWidget extends StatelessWidget {
  const _GuestFilterWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.filter,
      builder: (context, snapshot, _) {
        return snapshot.filtered
            ? Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Row(
                  children: [
                    InkWell(
                      splashColor: Colors.transparent,
                      child: FilterIconWidget(),
                      onTap: () => cubit.openSortFilterDialog(context),
                    ),
                    SizedBox(width: 10),
                    Expanded(child: _GuestFiltersWidget(data: snapshot)),
                  ],
                ),
              )
            : SizedBox.shrink();
      },
    );
  }
}

class _GuestFiltersWidget extends StatelessWidget {
  const _GuestFiltersWidget({required this.data});

  final GuestFilterData data;

  void _onFilterUpdated(BuildContext context, GuestFilterData data) {
    final cubit = context.read<GuestsCubit>();
    cubit.filter.value = data;
    cubit.onRefresh();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> filters = [];

    if (data.sortBy != null) {
      filters.add(
        FilterItemWidget(
          text: data.sortBy!.name,
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(sortBy: null));
          },
        ),
      );
    }

    if (data.status != null) {
      filters.add(
        FilterItemWidget(
          text: data.status!.localizedValue(context),
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(status: null));
          },
        ),
      );
    }

    if (data.minAge > 0 || data.maxAge < 100) {
      filters.add(
        FilterItemWidget(
          text: '${context.strings.age}: ${data.minAge} - ${data.maxAge}',
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(minAge: 0, maxAge: 100));
          },
        ),
      );
    }

    if (data.ageGroup != null) {
      filters.addAll([
        FilterItemWidget(
          text: data.ageGroup!.localizedValue(context),
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(ageGroup: null));
          },
        ),
      ]);
    }

    if (data.gender != null) {
      filters.add(
        FilterItemWidget(
          text: data.gender!.localizedValue(context),
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(gender: null));
          },
        ),
      );
    }

    if (data.table != null) {
      filters.add(
        FilterItemWidget(
          text: data.table!.name,
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(table: null));
          },
        ),
      );
    }

    if (data.menu != null) {
      filters.add(
        FilterItemWidget(
          text: data.menu!.name,
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(menu: null));
          },
        ),
      );
    }

    if (data.relationship != null) {
      filters.add(
        FilterItemWidget(
          text: data.relationship!.name,
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(relationship: null));
          },
        ),
      );
    }

    if (data.accommodation != null) {
      filters.add(
        FilterItemWidget(
          text: data.accommodation!.name,
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(accommodation: null));
          },
        ),
      );
    }

    if (data.tags.isNotEmpty) {
      filters.addAll(
        List.generate(data.tags.length, (index) {
          return FilterItemWidget(
            text: data.tags[index].name,
            onRemove: () {
              final items = [...data.tags]..removeAt(index);
              _onFilterUpdated(context, data.copyWith(tags: items));
            },
            space: index < data.tags.length - 1 ? 10 : 0,
          );
        }),
      );
    }

    return filters.isNotEmpty
        ? SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: filters),
          )
        : const SizedBox.shrink();
  }
}
