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

  final _tabKeys = List.generate(2, (_) => GlobalKey());
  final GlobalKey _fabKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);

    final cubit = context.read<GuestsCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (cubit.status.value.isEmpty) cubit.getGuests(tab: GuestTabs.status);
      if (cubit.table.value.isEmpty) cubit.getGuests(tab: GuestTabs.table);
      if (cubit.menu.value.isEmpty) cubit.getGuests(tab: GuestTabs.menu);
      if (cubit.relationship.value.isEmpty)
        cubit.getGuests(tab: GuestTabs.relationship);
      if (cubit.accommodation.value.isEmpty)
        cubit.getGuests(tab: GuestTabs.accommodation);
    });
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
      case MenuType.reset:
        cubit.onResetGuests(context);
        break;
      case MenuType.export:
        final result = await showExportFileAlert(context);
        if (result != null) {
          cubit.onExportGuests(context, result);
        }
        break;
      case MenuType.search:
        SearchGuestRoute().push<bool>(context);
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    final tabs = GuestTabs.values;

    final descriptions = [
      context.strings.tutorialGuestStatus,
      context.strings.tutorialGuestRelationship,
    ];

    return ShowCaseWrapper(
      tag: ScreenTag.guests,
      steps: [..._tabKeys, _fabKey],
      builder: (context, controller) {
        return ValueListenableBuilder(
          valueListenable: cubit.selection,
          builder: (context, snapshot, _) {
            return ValueListenableBuilder(
              valueListenable: cubit.count,
              builder: (context, count, child) {
                return ScaffoldWidget(
                  drawer: DrawerMenuWidget(context, theme: ThemeType.blue),
                  appBar: AppBarWidget(
                    title: snapshot
                        ? '${context.strings.selected} ($count)'
                        : context.strings.guestList,
                    automaticallyDrawer: true,
                    automaticallyResetButton: true,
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
                      : CircleShowCase(
                          showcaseKey: _fabKey,
                          title: context.strings.tutorialGuestAddTitle,
                          description: context.strings.tutorialGuestAddMessage,
                          controller: controller,
                          child: FloatingActionButton(
                            child: const Icon(Icons.add),
                            heroTag: context.strings.guestList,
                            onPressed: () => cubit.onCreateGuest(context),
                          ),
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
                          tabs: List.generate(tabs.length, (index) {
                            return index == 0 || index == 3
                                ? RectShowcaseWidget(
                                    showcaseKey: index == 0
                                        ? _tabKeys.first
                                        : _tabKeys.last,
                                    title: tabs[index].localizedValue(context),
                                    description: index == 0
                                        ? descriptions.first
                                        : descriptions.last,
                                    controller: controller,
                                    child: Tab(
                                      text: tabs[index].localizedValue(context),
                                    ),
                                  )
                                : Tab(
                                    text: tabs[index].localizedValue(context),
                                  );
                          }),
                          onTap: (index) {
                            if (state.isLoading) {
                              _tabController?.index =
                                  _tabController?.previousIndex ?? 0;
                            } else {
                              if (cubit.tab.value != tabs[index]) {
                                cubit.tab.value = tabs[index];
                                cubit.onUpdateCounter();
                              }
                            }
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
    );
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

    if (data.age != Constants.age) {
      filters.add(
        FilterItemWidget(
          text: '${context.strings.age}: ${data.age.min} - ${data.age.max}',
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(age: Constants.age));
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
