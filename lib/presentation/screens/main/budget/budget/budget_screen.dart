import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> with SingleTickerProviderStateMixin {
  TabController? _tabController;

  final _tabKeys = List.generate(2, (_) => GlobalKey());
  final GlobalKey _fabKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    context.read<BudgetCubit>().getBudgets();
  }

  Future<void> _onMenuChanged(BuildContext context, MenuType type) async {
    final cubit = context.read<BudgetCubit>();
    switch (type) {
      case MenuType.sortFilter:
        cubit.openSortFilterDialog(context);
        break;
      case MenuType.analytics:
        BudgetAnalyticsRoutes().push<void>(context);
        break;
      case MenuType.select:
        cubit.selection.value = true;
        MoveDeleteAlertManager.instance.showMoveDeleteDialog(
          context,
          onActionSelected: (action) {
            if (action == context.strings.moveToButton) {
              if (cubit.getBudgetIds().isNotEmpty) {
                cubit.onMoveBudgets(context);
              } else {
                context.strings.erMoveBudgetSelect.showToast();
              }
            } else if (action == context.strings.delete) {
              if (cubit.getBudgetIds().isNotEmpty) {
                cubit.onDeleteBudgets(context);
              } else {
                context.strings.erDeleteBudgetSelect.showToast();
              }
            }
          },
        );
        break;
      case MenuType.search:
        SearchBudgetRoute().push<bool>(context);
        break;
      case MenuType.export:
        final result = await showExportFileAlert(context);
        if (result != null) {
          cubit.onExportBudgets(context, result);
        }
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

    final tabs = [context.strings.status, context.strings.date, context.strings.category];

    final descriptions = [context.strings.tutorialBudgetStatus, context.strings.tutorialBudgetDate];

    return ShowCaseWrapper(
      tag: TutorialTag.budget,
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
                        : context.strings.budget,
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
                          title: context.strings.tutorialBudgetAddTitle,
                          description: context.strings.tutorialBudgetAddMessage,
                          controller: controller,
                          child: FloatingActionButton(
                            child: const Icon(Icons.add),
                            heroTag: context.strings.budget,
                            onPressed: () => cubit.onCreateExpenseRouteTap(context),
                          ),
                        ),
                  body: Column(
                    children: [
                      BlocBuilder<BudgetCubit, BudgetState>(
                        builder: (context, state) {
                          return Container(
                            height: kToolbarHeight - 15,
                            decoration: BoxDecoration(color: AppColors.cTabBackground),
                            child: TabBar(
                              controller: _tabController,
                              tabAlignment: TabAlignment.fill,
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
                                    }  else {
                                      cubit.getBudgets();
                                    }
                                  }
                                }
                              },
                            ),
                          );
                        },
                      ),
                      _BudgetFilterWidget(),
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            TabBudgetStatusWidget(),
                            TabBudgetDateWidget(),
                            TabBudgetCategoryWidget(),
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
      },
    );
  }
}

class _BudgetFilterWidget extends StatelessWidget {
  const _BudgetFilterWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BudgetCubit>();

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
                    Expanded(child: _BudgetFiltersWidget(data: snapshot)),
                  ],
                ),
              )
            : SizedBox.shrink();
      },
    );
  }
}

class _BudgetFiltersWidget extends StatelessWidget {
  const _BudgetFiltersWidget({required this.data});

  final BudgetFilterData data;

  void _onFilterUpdated(BuildContext context, BudgetFilterData data) {
    final cubit = context.read<BudgetCubit>();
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

    if (data.minPrice > minBudget || data.maxPrice < maxBudget) {
      filters.add(
        FilterItemWidget(
          text: '${context.strings.budget}: ${data.minPrice} - ${data.maxPrice}',
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(minPrice: minBudget, maxPrice: maxBudget));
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

    if (data.minPrice > minBudget || data.maxPrice < maxBudget) {
      filters.add(
        FilterItemWidget(
          text: '${context.strings.budget}: ${data.minPrice} - ${data.maxPrice}',
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(minPrice: minBudget, maxPrice: maxBudget));
          },
        ),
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
