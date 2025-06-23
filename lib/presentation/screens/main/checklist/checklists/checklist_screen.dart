import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> with SingleTickerProviderStateMixin {
  TabController? _tabController;

  final _tabKeys = List.generate(2, (_) => GlobalKey());
  final GlobalKey _fabKey = GlobalKey();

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
        cubit.openSortFilterDialog(context);
        break;
      case MenuType.analytics:
        ChecklistAnalyticsRoutes().push<void>(context);
        break;
      case MenuType.select:
        cubit.selection.value = true;
        MoveDeleteAlertManager.instance.showMoveDeleteDialog(
          context,
          onActionSelected: (action) {
            if (action == context.strings.moveToButton) {
              if (cubit.getTaskIds().isNotEmpty) {
                cubit.onMoveTasks(context);
              } else {
                context.strings.erMoveChecklistSelect.showToast();
              }
            } else if (action == context.strings.delete) {
              if (cubit.getTaskIds().isNotEmpty) {
                cubit.onDeleteTasks(context);
              } else {
                context.strings.erDeleteChecklistSelect.showToast();
              }
            }
          },
        );
        break;
      case MenuType.search:
        SearchChecklistRoute().push<bool>(context);
        break;
      case MenuType.export:
        final result = await showExportFileAlert(context);
        if (result != null) {
          cubit.onExportTasks(context, result);
        }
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
      context.strings.priority,
    ];

    final descriptions = [
      context.strings.tutorialCheckListStatus,
      context.strings.tutorialCheckListDate,
    ];

    return ShowCaseWrapper(
      tag: TutorialTag.checklist,
      steps: [..._tabKeys, _fabKey],
      builder: (context, controller) {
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
                        : context.strings.checklist,
                    onFilter: snapshot ? null : (type) => _onMenuChanged(context, type),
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
                          title: context.strings.tutorialCheckListAddTitle,
                          description: context.strings.tutorialCheckListAddTaskMessage,
                          controller: controller,
                          child: FloatingActionButton(
                            child: const Icon(Icons.add),
                            heroTag: context.strings.checklist,
                            onPressed: () => cubit.onCreateChecklistTap(context),
                          ),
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
                          tabAlignment: TabAlignment.fill,
                          labelPadding: EdgeInsets.zero,
                          tabs: List.generate(tabs.length, (index) {
                            return index == 0 || index == 1
                                ? RectShowcaseWidget(
                                    showcaseKey: index == 0 ? _tabKeys.first : _tabKeys.last,
                                    title: tabs[index],
                                    description: index == 0
                                        ? descriptions.first
                                        : descriptions.last,
                                    controller: controller,
                                    child: Tab(text: tabs[index]),
                                  )
                                : Tab(text: tabs[index]);
                          }),
                          onTap: (index) {
                            if (state.isLoading || state.isRefreshing) {
                              _tabController?.index = _tabController?.previousIndex ?? 0;
                            } else {
                              if (cubit.currentPage.value != index) {
                                cubit.onResetSelection();
                                cubit.currentPage.value = index;
                                if(index == 0 && cubit.status.value.isNotEmpty){
                                  cubit.statusRefreshKey.currentState?.show();
                                } else if(index == 1 && cubit.dates.value.isNotEmpty){
                                  cubit.dateRefreshKey.currentState?.show();
                                } else if(index == 2 && cubit.categories.value.isNotEmpty){
                                  cubit.categoryRefreshKey.currentState?.show();
                                } else if(index == 3 && cubit.priorities.value.isNotEmpty){
                                  cubit.priorityRefreshKey.currentState?.show();
                                } else {
                                  cubit.getChecklists();
                                }
                              }
                              cubit.onUpdateCounter();
                            }
                          },
                        ),
                      );
                    },
                  ),
                  _ChecklistFilterWidget(),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        TabChecklistStatusWidget(),
                        TabChecklistDateWidget(),
                        TabChecklistCategoryWidget(),
                        TabChecklistPriorityWidget(),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _ChecklistFilterWidget extends StatelessWidget {
  const _ChecklistFilterWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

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
                    Expanded(child: _CheckListFiltersWidget(data: snapshot)),
                  ],
                ),
              )
            : SizedBox.shrink();
      },
    );
  }
}

class _CheckListFiltersWidget extends StatelessWidget {
  const _CheckListFiltersWidget({required this.data});

  final ChecklistFilterData data;

  void _onFilterUpdated(BuildContext context, ChecklistFilterData data) {
    final cubit = context.read<ChecklistCubit>();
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

    if (data.priority != null) {
      filters.add(
        FilterItemWidget(
          text: data.priority!.when(
            low: () => context.strings.low,
            medium: () => context.strings.medium,
            high: () => context.strings.high,
          ),
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(priority: null));
          },
        ),
      );
    }

    if (data.startDate != null) {
      filters.add(
        FilterItemWidget(
          text: '${context.strings.startDate}: ${data.startDate?.todMMMYy()}',
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(startDate: null));
          },
        ),
      );
    }

    if (data.endDate != null) {
      filters.add(
        FilterItemWidget(
          text: '${context.strings.endDate}: ${data.endDate?.todMMMYy()}',
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(endDate: null));
          },
        ),
      );
    }

    if (data.dueDate != null) {
      filters.add(
        FilterItemWidget(
          text: data.dueDate!.when(
            overDue: () => context.strings.overdue,
            dueThisMonth: () => context.strings.dueThisMonth,
          ),
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(dueDate: null));
          },
        ),
      );
    }

    if (data.category != null) {
      filters.add(
        FilterItemWidget(
          text: data.category!.name,
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(category: null));
          },
        ),
      );
    }

    if (data.owner != null) {
      filters.add(
        FilterItemWidget(
          text: data.owner!.name,
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(owner: null));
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
